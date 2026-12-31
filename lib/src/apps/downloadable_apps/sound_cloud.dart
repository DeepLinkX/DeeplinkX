import 'package:deeplink_x/src/core/core.dart';

/// SoundCloud destination. Uses the target platform’s registered handler.
final class SoundCloud extends ProviderDestination implements Fallbackable {
  SoundCloud._(Uri link)
    : super('sound_cloud', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.soundcloud.android');

  /// Builds the track destination for SoundCloud.
  factory SoundCloud.openTrack({required String creator, required String track}) {
    if (!RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(creator) || !RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(track)) {
      throw ArgumentError('Invalid SoundCloud destination.');
    }
    return SoundCloud._(Uri.parse('https://soundcloud.com/$creator/$track'));
  }

  /// Builds the playlist destination for SoundCloud.
  factory SoundCloud.openPlaylist({required String creator, required String playlist}) {
    if (!RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(creator) || !RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(playlist)) {
      throw ArgumentError('Invalid SoundCloud destination.');
    }
    return SoundCloud._(Uri.parse('https://soundcloud.com/$creator/sets/$playlist'));
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('sound_cloud', appleId: '336353151', playListing: true);

  @override
  Uri get fallbackLink => website;
}
