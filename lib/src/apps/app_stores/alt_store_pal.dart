import 'package:deeplink_x/src/core/core.dart';

/// AltStorePal destination. Uses the target platform’s registered handler.
final class AltStorePal extends ProviderDestination implements StoreOpenAppPageAction {
  AltStorePal._(Uri link) : super('alt_store_pal', link, {PlatformType.ios: link});

  /// Build a destination for a validated identifier.
  factory AltStorePal.openAppPage({required String bundleId}) {
    if (!RegExp(r'^[a-zA-Z0-9-]+(?:[.][a-zA-Z0-9-]+)+$').hasMatch(bundleId) || bundleId == '.' || bundleId == '..') {
      throw ArgumentError('Invalid bundleId.');
    }
    return AltStorePal._(Uri.parse('altstore-pal://viewapp?bundleID=$bundleId'));
  }

  /// Opens the store independently of any content destination.
  static StoreHome open() => StoreHome('alt_store_pal');

  @override
  PlatformType get platform => PlatformType.ios;
}
