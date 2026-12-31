import 'package:deeplink_x/src/core/core.dart';

/// PocketCasts destination. Uses the target platform’s registered handler.
final class PocketCasts extends ProviderDestination implements Fallbackable {
  PocketCasts._(Uri link)
    : super('pocket_casts', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'au.com.shiftyjelly.pocketcasts');

  /// Builds the episode destination for PocketCasts.
  factory PocketCasts.openEpisode({required String episodeId, Duration? offset}) {
    if (!RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(episodeId) ||
        (offset != null && (offset.isNegative || offset.inMicroseconds % Duration.microsecondsPerSecond != 0))) {
      throw ArgumentError('Invalid PocketCasts destination.');
    }
    return PocketCasts._(
      Uri.https('pca.st', '/episode/$episodeId', offset == null ? null : {'t': offset.inSeconds.toString()}),
    );
  }

  /// Opens the show's share identifier, including provider-assigned aliases.
  factory PocketCasts.openShow({required String shareId}) {
    if (!RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(shareId) || shareId == 'episode') {
      throw ArgumentError('Invalid Pocket Casts show.');
    }
    return PocketCasts._(Uri.https('pca.st', '/$shareId'));
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('pocket_casts', appleId: '414834813', playListing: true);

  @override
  Uri get fallbackLink => website;
}
