import 'package:deeplink_x/src/core/core.dart';

/// Vimeo destination. Uses the target platform’s registered handler.
final class Vimeo extends ProviderDestination implements Fallbackable {
  Vimeo._(Uri link)
    : super('vimeo', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.vimeo.android.videoapp');

  /// Builds the video destination for Vimeo.
  factory Vimeo.openVideo({required String videoId, Duration? offset}) {
    if (!RegExp(r'^[1-9][0-9]*$').hasMatch(videoId) ||
        (offset != null && (offset.isNegative || offset.inMicroseconds % Duration.microsecondsPerSecond != 0))) {
      throw ArgumentError('Invalid Vimeo destination.');
    }
    final url = Uri.https('vimeo.com', '/$videoId');
    return Vimeo._(offset == null ? url : url.replace(fragment: 't=${offset.inSeconds}s'));
  }

  /// Opens a provider-issued unlisted video without dropping its access hash.
  /// Treat the link as private. Never include it in application logs.
  factory Vimeo.openUnlistedVideo({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host != 'vimeo.com' ||
        link.hasPort ||
        link.userInfo.isNotEmpty ||
        !RegExp(r'^/[1-9][0-9]*/[a-zA-Z0-9_-]+$').hasMatch(link.path)) {
      throw ArgumentError('Expected an unlisted Vimeo video.');
    }
    return Vimeo._(link);
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('vimeo', appleId: '425194759', playListing: true);

  @override
  Uri get fallbackLink => website;
}
