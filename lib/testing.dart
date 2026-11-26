import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x/src/utils/launcher_util.dart';

/// A deterministic launcher for tests that should never open external applications.
class FakeLauncher extends LauncherUtil {
  /// Creates a fake with caller-controlled installation and launch behavior.
  FakeLauncher(super.currentPlatform, {this.installed, this.openApp, this.openUrl, this.openIntent});

  /// Optional synchronous installation probe.
  final bool Function(App)? installed;

  /// Optional app-launch outcome.
  final bool Function(App)? openApp;

  /// Optional URL-launch outcome.
  final bool Function(Uri)? openUrl;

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
