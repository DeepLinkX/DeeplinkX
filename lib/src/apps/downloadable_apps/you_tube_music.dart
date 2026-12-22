import 'package:deeplink_x/src/core/core.dart';

/// YouTubeMusic destination. Confirm the installed edition handles the link.
final class YouTubeMusic extends ProviderDestination implements Fallbackable {
  YouTubeMusic._(Uri link)
    : super('you_tube_music', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.google.android.apps.youtube.music');

  /// Opens an existing YouTubeMusic link without creating a share or changing access.
  factory YouTubeMusic.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'music.youtube.com'}.contains(link.host) ||
        !RegExp(r'^/(watch|playlist|browse/.+|channel/.+)$').hasMatch(link.path)) {
      throw ArgumentError('Expected an HTTPS YouTubeMusic destination.');
    }
    return YouTubeMusic._(link);
  }

  @override
  Uri get fallbackLink => website;
}
