import 'package:deeplink_x/src/core/core.dart';
import 'package:deeplink_x/src/utils/instance_origin.dart';

/// PeerTube destination. Uses the target platform’s registered handler.
final class PeerTube extends ProviderDestination implements Fallbackable {
  PeerTube._(Uri link)
    : super('peer_tube', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'org.framasoft.peertube');

  /// Builds the video destination for PeerTube.
  factory PeerTube.openVideo({required Uri instance, required String videoId}) {
    if (!isInstanceOrigin(instance) || !RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(videoId)) {
      throw ArgumentError('Invalid PeerTube destination.');
    }
    return PeerTube._(Uri.parse('https://${instance.host}/w/$videoId'));
  }

  /// Opens a playlist on the selected server without fetching its contents.
  factory PeerTube.openPlaylist({required Uri instance, required String playlistId}) {
    if (!isInstanceOrigin(instance) || !RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(playlistId)) {
      throw ArgumentError('Invalid PeerTube playlist.');
    }
    return PeerTube._(Uri.https(instance.host, '/w/p/$playlistId'));
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('peer_tube', playListing: true);

  @override
  Uri get fallbackLink => website;
}
