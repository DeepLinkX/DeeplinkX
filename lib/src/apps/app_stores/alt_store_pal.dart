import 'package:deeplink_x/src/core/core.dart';

/// AltStorePal destination. Confirm the installed edition handles the link.
final class AltStorePal extends ProviderDestination implements StoreOpenAppPageAction {
  AltStorePal._(Uri link) : super('alt_store_pal', link, {PlatformType.ios: link});

  /// Build a destination for a validated identifier.
  factory AltStorePal.openAppPage({required String bundleId}) {
    if (!RegExp(r'^[a-zA-Z0-9-]+(?:[.][a-zA-Z0-9-]+)+$').hasMatch(bundleId) || bundleId == '.' || bundleId == '..') {
      throw ArgumentError('Invalid bundleId.');
    }
    return AltStorePal._(Uri.parse('altstore-pal://viewapp?bundleID=$bundleId'));
  }

  @override
  PlatformType get platform => PlatformType.ios;
}
