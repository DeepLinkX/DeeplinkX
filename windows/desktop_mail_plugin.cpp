#include "include/deeplink_x/desktop_mail_plugin.h"

#include <windows.h>
#include <appmodel.h>
#include <shlobj.h>
#include <shobjidl.h>
#include <wrl/client.h>
#include <flutter/method_channel.h>
#include <flutter/plugin_registrar_windows.h>
#include <flutter/standard_method_codec.h>

#include <string>
#include <vector>

namespace {
using Microsoft::WRL::ComPtr;
using flutter::EncodableMap;
using flutter::EncodableValue;

constexpr wchar_t kFamily[] = L"Microsoft.OutlookForWindows_8wekyb3d8bbwe";

// Resolve the application's registered model ID instead of guessing its suffix.
std::wstring OutlookAppId() {
  UINT32 count = 0;
  UINT32 length = 0;
  if (GetPackagesByPackageFamily(kFamily, &count, nullptr, &length, nullptr) !=
      ERROR_INSUFFICIENT_BUFFER) return {};
  std::vector<PWSTR> names(count);
  std::vector<wchar_t> text(length);
  if (GetPackagesByPackageFamily(kFamily, &count, names.data(), &length,
                                 text.data()) != ERROR_SUCCESS) return {};
  for (UINT32 i = 0; i < count; ++i) {
    PACKAGE_INFO_REFERENCE package = nullptr;
    if (OpenPackageInfoByFullName(names[i], 0, &package) != ERROR_SUCCESS) {
      continue;
    }
    UINT32 bytes = 0;
    UINT32 apps = 0;
    GetPackageApplicationIds(package, &bytes, nullptr, &apps);
    std::vector<BYTE> buffer(bytes);
    const LONG status =
        GetPackageApplicationIds(package, &bytes, buffer.data(), &apps);
    ClosePackageInfo(package);
    if (status == ERROR_SUCCESS && apps && bytes >= sizeof(PWSTR)) {
      return *reinterpret_cast<PCWSTR const*>(buffer.data());
    }
  }
  return {};
}

bool ActivateOutlook(const std::wstring& app, const std::wstring& uri) {
  ComPtr<IApplicationActivationManager> manager;
  if (FAILED(CoCreateInstance(CLSID_ApplicationActivationManager, nullptr,
                              CLSCTX_ALL, IID_PPV_ARGS(&manager)))) return false;
  DWORD pid = 0;
  if (uri.empty()) {
    return SUCCEEDED(manager->ActivateApplication(app.c_str(), nullptr,
                                                   AO_NONE, &pid));
  }
  ComPtr<IShellItem> item;
  ComPtr<IShellItemArray> items;
  if (FAILED(SHCreateItemFromParsingName(uri.c_str(), nullptr,
                                         IID_PPV_ARGS(&item))) ||
      FAILED(SHCreateShellItemArrayFromShellItem(item.Get(),
                                                  IID_PPV_ARGS(&items)))) {
    return false;
  }
  return SUCCEEDED(manager->ActivateForProtocol(app.c_str(), items.Get(), &pid));
}

// Read only an executable path from a known registration. Never interpret a
// registry command template, a caller-supplied path, or a shell command.
std::wstring RegisteredPath(HKEY root, PCWSTR key, PCWSTR expected) {
  std::vector<wchar_t> buffer(32768);
  DWORD bytes = static_cast<DWORD>(buffer.size() * sizeof(wchar_t));
  if (RegGetValueW(root, key, nullptr, RRF_RT_REG_SZ | RRF_RT_REG_EXPAND_SZ,
                   nullptr, buffer.data(), &bytes) != ERROR_SUCCESS) return {};
  std::wstring path(buffer.data());
  if (path.size() >= 2 && path.front() == L'"' && path.back() == L'"') {
    path = path.substr(1, path.size() - 2);
  }
  if (path.size() < 4 || path[1] != L':' || path[2] != L'\\' ||
      path.find(L'"') != std::wstring::npos ||
      _wcsicmp(path.c_str() + path.rfind(L'\\') + 1, expected) != 0) return {};
  const DWORD attributes = GetFileAttributesW(path.c_str());
  if (attributes == INVALID_FILE_ATTRIBUTES ||
      (attributes & FILE_ATTRIBUTE_DIRECTORY)) return {};
  return path;
}

std::wstring ClassicOutlook() {
  constexpr wchar_t key[] =
      L"SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\App Paths\\OUTLOOK.EXE";
  auto path = RegisteredPath(HKEY_LOCAL_MACHINE, key, L"OUTLOOK.EXE");
  if (path.empty()) path = RegisteredPath(HKEY_CURRENT_USER, key, L"OUTLOOK.EXE");
  return path;
}

bool Launch(const std::wstring& exe, bool outlook, const std::wstring& uri) {
  std::wstring args = L"\"" + exe + L"\"";
  if (!uri.empty()) {
    if (outlook) args += L" -c IPM.Note /mailto";
    args += L" \"" + uri + L"\"";
  }
  if (args.size() >= 32767) return false;
  STARTUPINFOW startup{};
  startup.cb = sizeof(startup);
  PROCESS_INFORMATION process{};
  if (!CreateProcessW(exe.c_str(), args.data(), nullptr, nullptr, FALSE, 0,
                      nullptr, nullptr, &startup, &process)) return false;
  CloseHandle(process.hThread);
  CloseHandle(process.hProcess);
  return true;
}

const std::string* Field(const EncodableMap& args, const char* name) {
  auto it = args.find(EncodableValue(name));
  return it == args.end() ? nullptr : std::get_if<std::string>(&it->second);
}

bool Dispatch(const std::string& method, const EncodableMap& args) {
  const auto* id = Field(args, "id");
  if (!id || (*id != "outlook" && *id != "proton_mail")) return false;
  const bool probe = method == "isAvailable";
  std::wstring uri;
  if (method == "openMail") {
    const auto* input = Field(args, "uri");
    if (!input || input->rfind("mailto:", 0) != 0) return false;
    // The Dart URI is percent-encoded, including quotes and line breaks.
    for (unsigned char ch : *input) {
      if (ch <= 32 || ch >= 127 || ch == '"' || ch == '\\') return false;
      uri.push_back(static_cast<wchar_t>(ch));
    }
  } else if (!probe && method != "openApplication") {
    return false;
  }

  const bool outlook = *id == "outlook";
  if (outlook) {
    const auto app = OutlookAppId();
    if (!app.empty() && (probe || ActivateOutlook(app, uri))) return true;
  }
  const auto exe = outlook ? ClassicOutlook() : RegisteredPath(
      HKEY_CURRENT_USER, L"SOFTWARE\\Clients\\Mail\\ProtonMail\\DefaultIcon",
      L"Proton Mail.exe");
  return !exe.empty() && (probe || Launch(exe, outlook, uri));
}
}  // namespace

void DesktopMailPluginRegisterWithRegistrar(
    FlutterDesktopPluginRegistrarRef registrar) {
  auto* plugin_registrar = flutter::PluginRegistrarManager::GetInstance()
      ->GetRegistrar<flutter::PluginRegistrarWindows>(registrar);
  flutter::MethodChannel<EncodableValue> channel(
      plugin_registrar->messenger(), "deeplink_x_windows",
      &flutter::StandardMethodCodec::GetInstance());
  channel.SetMethodCallHandler([](const auto& call, auto result) {
    const auto* args = call.arguments()
                           ? std::get_if<EncodableMap>(call.arguments())
                           : nullptr;
    result->Success(EncodableValue(args && Dispatch(call.method_name(), *args)));
  });
}
