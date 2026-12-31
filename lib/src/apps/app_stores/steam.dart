import 'package:deeplink_x/src/core/core.dart';

/// Steam destination. Uses the target platform’s registered handler.
final class Steam extends ProviderDestination implements Fallbackable, StoreOpenAppPageAction, MultiHostListing {
  Steam._(Uri link)
    : super('steam', link, {
        PlatformType.windows: Uri.parse('steam://store/${link.pathSegments.last}'),
        PlatformType.macos: Uri.parse('steam://store/${link.pathSegments.last}'),
        PlatformType.linux: Uri.parse('steam://store/${link.pathSegments.last}'),
      });

  /// Build a destination for a validated identifier.
  factory Steam.openAppPage({required String appId}) {
    if (!RegExp(r'^[0-9]+$').hasMatch(appId) || appId == '.' || appId == '..') {
      throw ArgumentError('Invalid appId.');
    }
    return Steam._(Uri.parse('https://store.steampowered.com/app/$appId'));
  }

  /// Opens the store independently of any content destination.
  static StoreHome open() => StoreHome('steam');

  @override
  List<PlatformType> get listingHosts => supportedPlatforms;
  @override
  Uri get fallbackLink => website;
  @override
  PlatformType get platform => PlatformType.windows;
}
