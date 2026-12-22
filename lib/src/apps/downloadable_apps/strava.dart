import 'package:deeplink_x/src/core/core.dart';

/// Strava destination. Confirm the installed edition handles the link.
final class Strava extends ProviderDestination implements Fallbackable {
  Strava._(Uri link)
    : super('strava', link, {PlatformType.android: link, PlatformType.ios: link}, androidPackageName: 'com.strava');

  /// Opens an existing Strava link without creating a share or changing access.
  factory Strava.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'www.strava.com', 'strava.com', 'strava.app.link'}.contains(link.host) ||
        !RegExp('^/[^/]+').hasMatch(link.path)) {
      throw ArgumentError('Expected an HTTPS Strava destination.');
    }
    return Strava._(link);
  }

  @override
  Uri get fallbackLink => website;
}
