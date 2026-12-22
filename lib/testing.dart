import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x/src/utils/launcher_util.dart';
import 'package:deeplink_x_platform_interface/deeplink_x_platform_interface.dart';
import 'package:flutter/services.dart';

/// A deterministic launcher for tests that should never open external applications.
class FakeLauncher extends LauncherUtil {
  /// Creates a fake with caller-controlled installation and launch behavior.
  FakeLauncher(
    super.currentPlatform, {
    this.installed,
    this.applicationId,
    this.openApp,
    this.openUrl,
    this.openNativeUrl,
    this.openIntent,
    this.androidPlatform,
  });

  /// Optional host lookup for Android listing tests.
  final Future<String?> Function()? applicationId;

  @override
  Future<String?> currentApplicationId() => applicationId?.call() ?? super.currentApplicationId();

  /// Optional synchronous installation probe.
  final bool Function(App)? installed;

  /// Optional app-launch outcome.
  final bool Function(App)? openApp;

  /// Optional URL-launch outcome.
  final bool Function(Uri)? openUrl;

  /// Native HTTP(S) handoffs, separate from browser launches.
  final bool Function(Uri, String?)? openNativeUrl;

  /// Optional adapter for testing direct Android operations without a device.
  final LauncherUtilPlatform? androidPlatform;

  @override
  LauncherUtilPlatform get intentPlatform => androidPlatform ?? _FakeIntents(this);

  @override
  Future<bool> launchNativeUrl(Uri uri, {String? packageName}) async => openNativeUrl?.call(uri, packageName) ?? true;

  /// Optional intent-launch outcome.
  final bool Function(AndroidIntentOption)? openIntent;

  @override
  Future<bool> isAppInstalled(App app) async =>
      app.supportedPlatforms.contains(currentPlatform) && (installed?.call(app) ?? true);

  @override
  Future<bool> launchApp(App app) async => openApp?.call(app) ?? true;

  @override
  Future<bool> launchUrl(Uri uri) async => openUrl?.call(uri) ?? true;

  @override
  Future<bool> launchIntent(AndroidIntentOption options) async => openIntent?.call(options) ?? true;
}

class _FakeIntents extends LauncherUtilPlatformFallback {
  _FakeIntents(this.launcher);

  final FakeLauncher launcher;

  @override
  Future<void> launchIntent(AndroidIntentOption options) async {
    if (!await launcher.launchIntent(options)) {
      throw PlatformException(code: 'no_handler');
    }
  }
}
