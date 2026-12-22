import 'package:deeplink_x/src/core/core.dart';

/// XiaomiGetApps destination. Uses the target platform’s registered handler.
final class XiaomiGetApps extends ProviderDestination implements StoreOpenAppPageAction {
  XiaomiGetApps._(Uri link)
    : super('xiaomi_get_apps', link, {PlatformType.android: link}, androidPackageName: 'com.xiaomi.mipicks');

  /// Build a destination for a validated identifier.
  factory XiaomiGetApps.openAppPage({required String packageName}) {
    if (!RegExp(r'^[a-zA-Z][A-Za-z0-9_]*(?:[.][A-Za-z0-9_]+)+$').hasMatch(packageName) ||
        packageName == '.' ||
        packageName == '..') {
      throw ArgumentError('Invalid packageName.');
    }
    return XiaomiGetApps._(Uri.parse('market://details?id=$packageName'));
  }

  @override
  PlatformType get platform => PlatformType.android;
}
