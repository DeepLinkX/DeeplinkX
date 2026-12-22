import 'package:deeplink_x/src/core/core.dart';

/// OppoAppMarket destination. Confirm the installed edition handles the link.
final class OppoAppMarket extends ProviderDestination implements StoreOpenAppPageAction {
  OppoAppMarket._(Uri link)
    : super('oppo_app_market', link, {PlatformType.android: link}, androidPackageName: 'com.heytap.market');

  /// Build a destination for a validated identifier.
  factory OppoAppMarket.openAppPage({required String packageName}) {
    if (!RegExp(r'^[a-zA-Z][A-Za-z0-9_]*(?:[.][A-Za-z0-9_]+)+$').hasMatch(packageName) ||
        packageName == '.' ||
        packageName == '..') {
      throw ArgumentError('Invalid packageName.');
    }
    return OppoAppMarket._(Uri.parse('market://details?id=$packageName'));
  }

  @override
  PlatformType get platform => PlatformType.android;
}
