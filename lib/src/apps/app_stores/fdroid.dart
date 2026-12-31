import 'package:deeplink_x/src/core/core.dart';
import 'package:deeplink_x/src/utils/android_application_id.dart';

/// FDroid destination. Uses the target platform’s registered handler.
final class FDroid extends ProviderDestination implements Fallbackable, StoreOpenAppPageAction {
  FDroid._(Uri link) : super('fdroid', link, {PlatformType.android: link}, androidPackageName: 'org.fdroid.fdroid');

  /// Build a destination for a validated identifier.
  factory FDroid.openAppPage({required String packageName}) {
    if (!isAndroidApplicationId(packageName)) {
      throw ArgumentError('Invalid packageName.');
    }
    return FDroid._(Uri.parse('https://f-droid.org/packages/$packageName'));
  }

  /// Opens the store independently of any content destination.
  static StoreHome open() => StoreHome('fdroid');

  @override
  Uri get fallbackLink => website;
  @override
  PlatformType get platform => PlatformType.android;
}
