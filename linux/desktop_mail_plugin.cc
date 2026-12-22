#include "include/deeplink_x/desktop_mail_plugin.h"

#include <gio/gdesktopappinfo.h>
#include <cstring>

namespace {
const char* ReadString(FlValue* args, const char* key) {
  if (!args || fl_value_get_type(args) != FL_VALUE_TYPE_MAP) return nullptr;
  FlValue* value = fl_value_lookup_string(args, key);
  if (!value || fl_value_get_type(value) != FL_VALUE_TYPE_STRING) return nullptr;
  return fl_value_get_string(value);
}

bool Dispatch(const char* method, FlValue* args) {
  const char* id = ReadString(args, "id");
  if (g_strcmp0(id, "proton-mail.desktop") != 0) return false;

  // Resolve the specific desktop entry, independent of the user's default.
  g_autoptr(GDesktopAppInfo) info = g_desktop_app_info_new(id);
  if (!info || g_desktop_app_info_get_is_hidden(info)) return false;
  GAppInfo* app = G_APP_INFO(info);
  if (strcmp(method, "isAvailable") == 0) return true;
  if (strcmp(method, "openApplication") == 0) {
    return g_app_info_launch(app, nullptr, nullptr, nullptr);
  }

  const char* uri = ReadString(args, "uri");
  if (strcmp(method, "openMail") != 0 || !uri ||
      !g_str_has_prefix(uri, "mailto:") || !g_app_info_supports_uris(app)) {
    return false;
  }
  GList urls = {const_cast<char*>(uri), nullptr, nullptr};
  return g_app_info_launch_uris(app, &urls, nullptr, nullptr);
}

void Handle(FlMethodChannel*, FlMethodCall* call, gpointer) {
  const bool accepted = Dispatch(fl_method_call_get_name(call),
                                 fl_method_call_get_args(call));
  g_autoptr(FlValue) result = fl_value_new_bool(accepted);
  fl_method_call_respond_success(call, result, nullptr);
}
}  // namespace

void desktop_mail_plugin_register_with_registrar(FlPluginRegistrar* registrar) {
  g_autoptr(FlStandardMethodCodec) codec = fl_standard_method_codec_new();
  g_autoptr(FlMethodChannel) channel = fl_method_channel_new(
      fl_plugin_registrar_get_messenger(registrar), "deeplink_x_linux",
      FL_METHOD_CODEC(codec));
  fl_method_channel_set_method_call_handler(channel, Handle, nullptr, nullptr);
}
