import 'package:deeplink_x_platform_interface/deeplink_x_platform_interface.dart';
import 'package:flutter/services.dart';

/// Sends named requests to the desktop plugin without a default mail handler.
mixin DesktopMailChannel on LauncherUtilPlatform {
  /// The platform-specific native channel.
  MethodChannel get mailChannel;

  @override
  Future<bool> launchAppByPackageName(String packageName) async =>
      await mailChannel.invokeMethod<bool>('openApplication', {'id': packageName}) ?? false;

  @override
  Future<bool> launchNativeUrl(Uri uri, {String? packageName}) async {
    if (packageName == null || !uri.isScheme('mailto') || uri.hasAuthority || uri.hasFragment) {
      return false;
    }
    return await mailChannel.invokeMethod<bool>('openMail', {'id': packageName, 'uri': uri.toString()}) ?? false;
  }
}
