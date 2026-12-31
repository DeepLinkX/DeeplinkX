#pragma once
#include <flutter_plugin_registrar.h>

#ifdef FLUTTER_PLUGIN_IMPL
#define DESKTOP_MAIL_EXPORT __declspec(dllexport)
#else
#define DESKTOP_MAIL_EXPORT __declspec(dllimport)
#endif

extern "C" DESKTOP_MAIL_EXPORT void DesktopMailPluginRegisterWithRegistrar(
    FlutterDesktopPluginRegistrarRef registrar);
