import 'package:deeplink_x/src/core/core.dart';
import 'package:deeplink_x/src/utils/android_application_id.dart';

/// OppoAppMarket destination. Uses the target platform’s registered handler.
final class OppoAppMarket extends ProviderDestination implements StoreOpenAppPageAction {
  OppoAppMarket._(Uri link)
    : super('oppo_app_market', link, {PlatformType.android: link}, androidPackageName: 'com.heytap.market');

  /// Build a destination for a validated identifier.
  factory OppoAppMarket.openAppPage({required String packageName}) {
    if (!isAndroidApplicationId(packageName)) {
      throw ArgumentError('Invalid packageName.');
    }
    return OppoAppMarket._(Uri.parse('market://details?id=$packageName'));
  }

  /// Opens the store independently of any content destination.
  static StoreHome open() => StoreHome('oppo_app_market');

  @override
  PlatformType get platform => PlatformType.android;
}
