import 'package:deeplink_x/src/core/core.dart';

/// AltStoreClassic destination. Uses the target platform’s registered handler.
final class AltStoreClassic extends ProviderDestination implements StoreOpenAppPageAction {
  AltStoreClassic._(Uri link) : super('alt_store_classic', link, {PlatformType.ios: link});

  /// Build a destination for a validated identifier.
  factory AltStoreClassic.openAppPage({required String bundleId}) {
    if (!RegExp(r'^[a-zA-Z0-9-]+(?:[.][a-zA-Z0-9-]+)+$').hasMatch(bundleId) || bundleId == '.' || bundleId == '..') {
      throw ArgumentError('Invalid bundleId.');
    }
    return AltStoreClassic._(Uri.parse('altstore-classic://viewapp?bundleID=$bundleId'));
  }

  /// Opens the store independently of any content destination.
  static StoreHome open() => StoreHome('alt_store_classic');

  @override
  PlatformType get platform => PlatformType.ios;
}
