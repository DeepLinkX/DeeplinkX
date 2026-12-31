import 'package:deeplink_x/src/core/core.dart';

/// AppleMusic destination. Uses the target platform’s registered handler.
final class AppleMusic extends ProviderDestination implements Fallbackable {
  AppleMusic._(Uri link)
    : super('apple_music', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
        PlatformType.macos: link.replace(scheme: 'music'),
      }, androidPackageName: 'com.apple.android.music');

  /// Builds the track destination for AppleMusic.
  factory AppleMusic.openTrack({
    required String storefront,
    required String slug,
    required String albumId,
    required String trackId,
  }) {
    if (!RegExp(r'^[a-z]{2}$').hasMatch(storefront) ||
        !RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(slug) ||
        !RegExp(r'^[1-9][0-9]*$').hasMatch(albumId) ||
        !RegExp(r'^[1-9][0-9]*$').hasMatch(trackId)) {
      throw ArgumentError('Invalid AppleMusic destination.');
    }
    return AppleMusic._(Uri.parse('https://music.apple.com/$storefront/album/$slug/$albumId?i=$trackId'));
  }

  /// Builds the album destination for AppleMusic.
  factory AppleMusic.openAlbum({required String storefront, required String slug, required String albumId}) {
    if (!RegExp(r'^[a-z]{2}$').hasMatch(storefront) ||
        !RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(slug) ||
        !RegExp(r'^[1-9][0-9]*$').hasMatch(albumId)) {
      throw ArgumentError('Invalid AppleMusic destination.');
    }
    return AppleMusic._(Uri.parse('https://music.apple.com/$storefront/album/$slug/$albumId'));
  }

  /// Builds the playlist destination for AppleMusic.
  factory AppleMusic.openPlaylist({required String storefront, required String slug, required String playlistId}) {
    if (!RegExp(r'^[a-z]{2}$').hasMatch(storefront) ||
        !RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(slug) ||
        !RegExp(r'^[A-Za-z0-9_-][A-Za-z0-9_.-]*$').hasMatch(playlistId)) {
      throw ArgumentError('Invalid AppleMusic destination.');
    }
    return AppleMusic._(Uri.parse('https://music.apple.com/$storefront/playlist/$slug/$playlistId'));
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('apple_music', appleId: '1108187390', playListing: true);

  @override
  Uri get fallbackLink => website;
}
