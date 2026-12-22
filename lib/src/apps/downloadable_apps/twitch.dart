import 'package:deeplink_x/src/core/core.dart';

/// Twitch destination. Confirm the installed edition handles the link.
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

  /// Opens an existing Twitch link without creating a share or changing access.
  factory Twitch.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'www.twitch.tv', 'twitch.tv'}.contains(link.host) ||
        link.pathSegments.firstOrNull == 'videos' && link.pathSegments.length < 2 ||
        !RegExp(r'^/(?:videos/[0-9]+|[a-zA-Z0-9_]+)/?$').hasMatch(link.path)) {
      throw ArgumentError('Expected an HTTPS Twitch destination.');
    }
    return Twitch._(link);
  }

  @override
  Uri get fallbackLink => website;
}
