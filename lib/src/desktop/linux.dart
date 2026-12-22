import 'package:deeplink_x/src/desktop/mail_channel.dart';
import 'package:deeplink_x_linux/deeplink_x_linux.dart';
import 'package:deeplink_x_platform_interface/deeplink_x_platform_interface.dart';
import 'package:flutter/services.dart';

/// Retains the hosted URL launcher and registers the bundled desktop mail channel.
final class DeeplinkXLinux extends LauncherUtilLinux with DesktopMailChannel {
  /// Called by the generated Flutter plugin registrant.
  static void registerWith() {
    LauncherUtilPlatform.instance = DeeplinkXLinux();
  }

  @override
  MethodChannel get mailChannel => const MethodChannel('deeplink_x_linux');

  @override
  Future<bool> isAppInstalledByPackageName(String packageName) async =>
      await mailChannel.invokeMethod<bool>('isAvailable', {'id': packageName}) ?? false;
}
