import 'package:deeplink_x/src/core/core.dart';

/// YouTubeMusic destination. Uses the target platform’s registered handler.
final class YouTubeMusic extends ProviderDestination implements Fallbackable {
  YouTubeMusic._(Uri link)
    : super('you_tube_music', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.google.android.apps.youtube.music');

  /// Builds the track destination for YouTubeMusic.
  factory YouTubeMusic.openTrack({required String trackId}) {
    if (!RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(trackId)) {
      throw ArgumentError('Invalid YouTubeMusic destination.');
    }
    return YouTubeMusic._(Uri.parse('https://music.youtube.com/watch?v=$trackId'));
  }

  /// Builds the playlist destination for YouTubeMusic.
  factory YouTubeMusic.openPlaylist({required String playlistId}) {
    if (!RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(playlistId)) {
      throw ArgumentError('Invalid YouTubeMusic destination.');
    }
    return YouTubeMusic._(Uri.parse('https://music.youtube.com/playlist?list=$playlistId'));
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('you_tube_music', appleId: '1017492454', playListing: true);

  @override
  Uri get fallbackLink => website;
}
