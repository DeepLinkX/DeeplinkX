import 'package:deeplink_x/src/core/core.dart';

/// NavitimeJourney destination. Confirm the installed edition handles the link.
final class NavitimeJourney extends ProviderDestination implements Fallbackable {
  NavitimeJourney._(Uri link)
    : super('navitime_journey', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.navitime.local.navitime');

  /// Opens an existing NavitimeJourney link without creating a share or changing access.
  factory NavitimeJourney.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'www.navitime.co.jp', 'navitime.co.jp'}.contains(link.host) ||
        link.pathSegments.where((part) => part.isNotEmpty).isEmpty) {
      throw ArgumentError('Expected an HTTPS NavitimeJourney destination.');
    }
    return NavitimeJourney._(link);
  }

  @override
  Uri get fallbackLink => website;
}
