import 'package:deeplink_x/src/desktop/mail_channel.dart';
import 'package:deeplink_x_macos/deeplink_x_macos.dart';
import 'package:deeplink_x_platform_interface/deeplink_x_platform_interface.dart';
import 'package:flutter/services.dart';

/// Retains the hosted URL launcher and registers the bundled desktop mail channel.
final class DeeplinkXMacOS extends LauncherUtilMacOS with DesktopMailChannel {
  /// Called by the generated Flutter plugin registrant.
  static void registerWith() {
    LauncherUtilPlatform.instance = DeeplinkXMacOS();
  }

  @override
  MethodChannel get mailChannel => const MethodChannel('deeplink_x_macos');
}
