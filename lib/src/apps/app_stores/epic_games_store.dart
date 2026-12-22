import 'package:deeplink_x/src/core/core.dart';

/// EpicGamesStore destination. Confirm the installed edition handles the link.
final class EpicGamesStore extends ProviderDestination implements Fallbackable, StoreOpenAppPageAction {
  EpicGamesStore._(Uri link) : super('epic_games_store', link, {PlatformType.ios: link});

  /// Opens an existing EpicGamesStore link without creating a share or changing access.
  factory EpicGamesStore.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'store.epicgames.com'}.contains(link.host) ||
        !RegExp('^/[^/]+/p/[^/]+').hasMatch(link.path)) {
      throw ArgumentError('Expected an HTTPS EpicGamesStore destination.');
    }
    return EpicGamesStore._(link);
  }

  @override
  Uri get fallbackLink => website;
  @override
  PlatformType get platform => PlatformType.ios;
}
