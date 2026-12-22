import 'package:deeplink_x/src/core/core.dart';

/// GaiaGps destination. Confirm the installed edition handles the link.
final class GaiaGps extends ProviderDestination implements Fallbackable {
  GaiaGps._(Uri link)
    : super('gaia_gps', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.trailbehind.android.gaiagps.pro');

  /// Opens an existing GaiaGps link without creating a share or changing access.
  factory GaiaGps.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'www.gaiagps.com', 'gaiagps.com'}.contains(link.host) ||
        !RegExp('^/(public|map|datasummary|routes|track|waypoint)/.+').hasMatch(link.path)) {
      throw ArgumentError('Expected an HTTPS GaiaGps destination.');
    }
    return GaiaGps._(link);
  }

  @override
  Uri get fallbackLink => website;
}
