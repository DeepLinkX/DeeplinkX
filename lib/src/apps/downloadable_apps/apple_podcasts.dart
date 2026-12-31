import 'package:deeplink_x/src/core/core.dart';

/// ApplePodcasts destination. Uses the target platform’s registered handler.
final class ApplePodcasts extends ProviderDestination implements Fallbackable {
  ApplePodcasts._(Uri link)
    : super('apple_podcasts', link, {PlatformType.ios: link, PlatformType.macos: link.replace(scheme: 'podcasts')});

  /// Builds the episode destination for ApplePodcasts.
  factory ApplePodcasts.openEpisode({
    required String storefront,
    required String slug,
    required String showId,
    required String episodeId,
  }) {
    if (!RegExp(r'^[a-z]{2}$').hasMatch(storefront) ||
        !RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(slug) ||
        !RegExp(r'^[1-9][0-9]*$').hasMatch(showId) ||
        !RegExp(r'^[1-9][0-9]*$').hasMatch(episodeId)) {
      throw ArgumentError('Invalid ApplePodcasts destination.');
    }
    return ApplePodcasts._(Uri.parse('https://podcasts.apple.com/$storefront/podcast/$slug/id$showId?i=$episodeId'));
  }

  /// Builds the show destination for ApplePodcasts.
  factory ApplePodcasts.openShow({required String storefront, required String slug, required String showId}) {
    if (!RegExp(r'^[a-z]{2}$').hasMatch(storefront) ||
        !RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(slug) ||
        !RegExp(r'^[1-9][0-9]*$').hasMatch(showId)) {
      throw ArgumentError('Invalid ApplePodcasts destination.');
    }
    return ApplePodcasts._(Uri.parse('https://podcasts.apple.com/$storefront/podcast/$slug/id$showId'));
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('apple_podcasts', appleId: '525463029');

  @override
  Uri get fallbackLink => website;
}
