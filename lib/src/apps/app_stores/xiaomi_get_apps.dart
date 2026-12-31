import 'package:deeplink_x/src/core/core.dart';
import 'package:deeplink_x/src/utils/android_application_id.dart';

/// XiaomiGetApps destination. Uses the target platform’s registered handler.
final class XiaomiGetApps extends ProviderDestination implements StoreOpenAppPageAction {
  XiaomiGetApps._(Uri link)
    : super('xiaomi_get_apps', link, {PlatformType.android: link}, androidPackageName: 'com.xiaomi.mipicks');

  /// Build a destination for a validated identifier.
  factory XiaomiGetApps.openAppPage({required String packageName}) {
    if (!isAndroidApplicationId(packageName)) {
      throw ArgumentError('Invalid packageName.');
    }
    return XiaomiGetApps._(Uri.parse('market://details?id=$packageName'));
  }

  /// Opens the store independently of any content destination.
  static StoreHome open() => StoreHome('xiaomi_get_apps');

  @override
  PlatformType get platform => PlatformType.android;
}
