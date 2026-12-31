import 'package:deeplink_x/src/core/core.dart';

/// Spotify destination. Uses the target platform’s registered handler.
final class Spotify extends ProviderDestination implements Fallbackable {
  Spotify._(Uri link)
    : super('spotify', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
        PlatformType.macos: Uri.parse('spotify:${link.pathSegments.join(':')}'),
        PlatformType.windows: Uri.parse('spotify:${link.pathSegments.join(':')}'),
        PlatformType.linux: Uri.parse('spotify:${link.pathSegments.join(':')}'),
      }, androidPackageName: 'com.spotify.music');

  /// Builds the track destination for Spotify.
  factory Spotify.openTrack({required String trackId}) {
    if (!RegExp(r'^[A-Za-z0-9]{22}$').hasMatch(trackId)) {
      throw ArgumentError('Invalid Spotify destination.');
    }
    return Spotify._(Uri.parse('https://open.spotify.com/track/$trackId'));
  }

  /// Builds the album destination for Spotify.
  factory Spotify.openAlbum({required String albumId}) {
    if (!RegExp(r'^[A-Za-z0-9]{22}$').hasMatch(albumId)) {
      throw ArgumentError('Invalid Spotify destination.');
    }
    return Spotify._(Uri.parse('https://open.spotify.com/album/$albumId'));
  }

  /// Builds the playlist destination for Spotify.
  factory Spotify.openPlaylist({required String playlistId}) {
    if (!RegExp(r'^[A-Za-z0-9]{22}$').hasMatch(playlistId)) {
      throw ArgumentError('Invalid Spotify destination.');
    }
    return Spotify._(Uri.parse('https://open.spotify.com/playlist/$playlistId'));
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('spotify', appleId: '324684580', playListing: true);

  @override
  Uri get fallbackLink => website;
}
