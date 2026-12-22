import 'package:deeplink_x/src/core/core.dart';

/// Spotify destination. Confirm the installed edition handles the link.
final class Spotify extends ProviderDestination implements Fallbackable {
  Spotify._(Uri link)
    : super('spotify', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
        PlatformType.macos: Uri.parse('spotify:${link.pathSegments.join(':')}'),
        PlatformType.windows: Uri.parse('spotify:${link.pathSegments.join(':')}'),
        PlatformType.linux: Uri.parse('spotify:${link.pathSegments.join(':')}'),
      }, androidPackageName: 'com.spotify.music');

  /// Opens an existing Spotify link without creating a share or changing access.
  factory Spotify.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'open.spotify.com'}.contains(link.host) ||
        !RegExp(r'^/(track|album|playlist|artist|episode|show)/[A-Za-z0-9]{22}$').hasMatch(link.path)) {
      throw ArgumentError('Expected an HTTPS Spotify destination.');
    }
    return Spotify._(link);
  }

  @override
  Uri get fallbackLink => website;
}
