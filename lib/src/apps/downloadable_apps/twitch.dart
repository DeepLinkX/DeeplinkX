import 'package:deeplink_x/src/core/core.dart';

/// Twitch destination. Uses the target platform’s registered handler.
final class Twitch extends ProviderDestination implements Fallbackable {
  Twitch._(Uri link)
    : super('twitch', link, {
        PlatformType.android: Uri.parse(
          link.pathSegments.first == 'videos'
              ? 'twitch://video/${link.pathSegments[1]}'
              : 'twitch://stream/${link.pathSegments.first}',
        ),
        PlatformType.ios: Uri.parse(
          link.pathSegments.first == 'videos'
              ? 'twitch://video/${link.pathSegments[1]}'
              : 'twitch://stream/${link.pathSegments.first}',
        ),
      }, androidPackageName: 'tv.twitch.android.app');

  /// Builds the channel destination for Twitch.
  factory Twitch.openChannel({required String channel}) {
    if (channel == 'videos' || !RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(channel)) {
      throw ArgumentError('Invalid Twitch destination.');
    }
    return Twitch._(Uri.parse('https://www.twitch.tv/$channel'));
  }

  /// Builds the video destination for Twitch.
  factory Twitch.openVideo({required String videoId}) {
    if (!RegExp(r'^[1-9][0-9]*$').hasMatch(videoId)) {
      throw ArgumentError('Invalid Twitch destination.');
    }
    return Twitch._(Uri.parse('https://www.twitch.tv/videos/$videoId'));
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('twitch', appleId: '460177396', playListing: true);

  @override
  Uri get fallbackLink => website;
}
