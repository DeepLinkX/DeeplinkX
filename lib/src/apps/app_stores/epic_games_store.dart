import 'package:deeplink_x/src/core/core.dart';

/// EpicGamesStore destination. Uses the target platform’s registered handler.
final class EpicGamesStore extends ProviderDestination implements Fallbackable, StoreOpenAppPageAction {
  EpicGamesStore._(Uri link) : super('epic_games_store', link, {PlatformType.ios: link});

  /// Builds the app page destination for EpicGamesStore.
  factory EpicGamesStore.openAppPage({required String locale, required String productSlug}) {
    if (!RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(locale) || !RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(productSlug)) {
      throw ArgumentError('Invalid EpicGamesStore destination.');
    }
    return EpicGamesStore._(Uri.parse('https://store.epicgames.com/$locale/p/$productSlug'));
  }

  /// Opens the store independently of any content destination.
  static StoreHome open() => StoreHome('epic_games_store');

  @override
  Uri get fallbackLink => website;
  @override
  PlatformType get platform => PlatformType.ios;
}
