// ignore_for_file: avoid_catches_without_on_clauses, avoid_catching_errors

import 'package:deeplink_x/src/apps/downloadable_apps/named_mail.dart';
import 'package:deeplink_x/src/core/enums/platform_type.dart';
import 'package:deeplink_x/src/core/interfaces/app_interface.dart';
import 'package:deeplink_x/src/utils/mail_stub.dart' if (dart.library.io) 'package:deeplink_x/src/utils/mail_io.dart';
import 'package:deeplink_x_platform_interface/deeplink_x_platform_interface.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// A utility class for launching URLs and applications.
///
/// This class provides methods to launch URLs, intents, and check for app installations
/// on Android devices. It acts as a wrapper around the platform-specific implementations
/// provided by the `deeplink_x_platform_interface` package.
class LauncherUtil {
  /// Creates a new instance of [LauncherUtil].
  ///
  /// Takes a [PlatformType] parameter that specifies the current platform
  /// on which the application is running. This platform information is used
  /// to determine the appropriate launching behavior for URLs and applications.
  LauncherUtil(this.currentPlatform, {this.mailRunner = openMailTarget});

  /// Invokes a registered mail target using a fixed path.
  final Future<bool> Function(String, String, Uri?) mailRunner;

  /// The current platform type of the device.
  ///
  /// This field stores the platform type (e.g., Android, iOS) on which
  /// the application is running. It's used to determine platform-specific
  /// behaviors for URL and app launching operations.
  final PlatformType currentPlatform;

  /// Launches a URL using the platform-specific implementation.
  ///
  /// Returns a [Future<bool>] indicating whether the URL was successfully launched.
  Future<bool> launchUrl(Uri uri) async => LauncherUtilPlatform.instance.launchUrl(uri);

  /// Opens an HTTP or HTTPS link without browser fallback.
  Future<bool> launchNativeUrl(Uri uri, {String? packageName}) =>
      LauncherUtilPlatform.instance.launchNativeUrl(uri, packageName: packageName);

  /// Android intent adapter used by this launcher.
  LauncherUtilPlatform get intentPlatform => LauncherUtilPlatform.instance;

  /// Launches an Android intent with the specified options.
  ///
  /// Takes an [AndroidIntentOption] object that contains the intent configuration.
  Future<bool> launchIntent(AndroidIntentOption options) async {
    if (currentPlatform != PlatformType.android) {
      return false;
    }
    try {
      await intentPlatform.launchIntent(options);
      return true;
    } on PlatformException catch (error) {
      if (error.code == 'no_handler' ||
          error.code == 'ACTIVITY_NOT_FOUND' ||
          error.message?.contains('No Activity found') == true) {
        return false;
      }
      rethrow;
    }
  }

  /// Launches an application using the provided [App] configuration.
  ///
  /// Takes an [App] object containing the application details such as
  /// Android package name and custom URL scheme.
  ///
  /// Returns a [Future<bool>] indicating whether the application was
  /// successfully launched. Returns `true` if the launch was successful,
  /// `false` otherwise.
  Future<bool> launchApp(App app) async {
    final client = app is NamedMailCompose ? app.client : app;
    if (client is NamedMailClient) {
      final path = client.desktopTargets[currentPlatform];
      if (path != null) {
        if (!app.supportedPlatforms.contains(currentPlatform)) {
          return false;
        }
        return mailRunner(currentPlatform.value, path, app is NamedMailCompose ? app.draft.toUri() : null);
      }
    }
    final id = currentPlatform == PlatformType.android ? app.androidPackageName : app.customScheme;
    if (id == null || id.isEmpty) {
      return false;
    }
    return currentPlatform == PlatformType.android ? launchAppByPackageName(id) : launchAppByScheme(id);
  }

  /// Checks if an application is installed on the device.
  ///
  /// Takes an [App] object containing the application details such as
  /// Android package name and custom URL scheme.
  ///
  /// Returns a [Future<bool>] indicating whether the application is installed.
  /// Returns `true` if the application is installed, `false` otherwise.
  Future<bool> isAppInstalled(App app) async {
    final client = app is NamedMailCompose ? app.client : app;
    if (client is NamedMailClient) {
      final path = client.desktopTargets[currentPlatform];
      if (path != null) {
        if (!app.supportedPlatforms.contains(currentPlatform)) {
          return false;
        }
        return hasMailTarget(currentPlatform.value, path);
      }
    }
    if (!app.supportedPlatforms.contains(currentPlatform)) {
      return false;
    }

    final name = switch (currentPlatform) {
      PlatformType.android => app.androidPackageName,
      PlatformType.macos => app.macosBundleIdentifier,
      _ => app.customScheme,
    };
    if (name == null || name.isEmpty) {
      return false;
    }
    return currentPlatform == PlatformType.android || currentPlatform == PlatformType.macos
        ? isAppInstalledByPackageName(name)
        : isAppInstalledByScheme(name);
  }

  /// Launches an Android application specified by its package name.
  ///
  /// Takes a [String] representing the package name of the application to launch.
  ///
  /// Returns a [Future<bool>] indicating whether the application was successfully launched.
  @visibleForTesting
  Future<bool> launchAppByPackageName(String packageName) async =>
      LauncherUtilPlatform.instance.launchAppByPackageName(packageName);

  /// Launches an application using a custom URL scheme.
  ///
  /// Takes a [String] representing the custom scheme to launch.
  ///
  /// Returns a [Future<bool>] indicating whether the application was successfully launched.
  @visibleForTesting
  Future<bool> launchAppByScheme(String scheme) async => LauncherUtilPlatform.instance.launchAppByScheme(scheme);

  /// Checks if an application is installed on the device by its package name.
  ///
  /// Takes a [String] representing the package name of the application to check.
  ///
  /// Returns a [Future<bool>] indicating whether the application is installed.
  @visibleForTesting
  Future<bool> isAppInstalledByPackageName(String packageName) async =>
      LauncherUtilPlatform.instance.isAppInstalledByPackageName(packageName);

  /// Checks if an application is installed on the device by its custom URL scheme.
  ///
  /// Takes a [String] representing the custom scheme to check.
  ///
  /// Returns a [Future<bool>] indicating whether the application is installed.
  @visibleForTesting
  Future<bool> isAppInstalledByScheme(String scheme) async =>
      LauncherUtilPlatform.instance.isAppInstalledByScheme(scheme);
}
