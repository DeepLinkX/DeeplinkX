import 'package:deeplink_x/src/core/enums/platform_type.dart';
import 'package:deeplink_x/src/utils/android_application_id.dart';
import 'package:deeplink_x/src/utils/application_id_stub.dart'
    if (dart.library.io) 'package:deeplink_x/src/utils/application_id_io.dart';
import 'package:deeplink_x/src/utils/platform_util.dart';

/// Identifies the running Android app for store listing actions.
// Keep the lookup alongside the static store APIs without requiring an instance.
// ignore: avoid_classes_with_only_static_members
abstract final class CurrentAppPage {
  /// Returns the Android application ID of the installed build, including
  /// any product flavor or build type suffix.
  ///
  /// Await once and pass the result as `packageName` to each store's
  /// `openAppPage` method. A listing may not exist for a particular build.
  /// Huawei AppGallery also requires its own listing ID.
  ///
  /// Throws [UnsupportedError] outside Android, including in a browser.
  /// Throws [StateError] for an empty or invalid application ID.
  /// Errors from the platform metadata lookup propagate to the caller.
  static Future<String> packageName() async {
    if (PlatformUtil().getCurrentPlatform() != PlatformType.android) {
      throw UnsupportedError('CurrentAppPage.packageName requires Android');
    }
    final id = await readApplicationId();
    if (id == null || !isAndroidApplicationId(id)) {
      throw StateError('Invalid Android application ID for the running app');
    }
    return id;
  }
}
