import 'package:deeplink_x/src/core/core.dart';

/// TransitJourney destination. Confirm the installed edition handles the link.
final class TransitJourney extends ProviderDestination implements Fallbackable {
  TransitJourney._(Uri link)
    : super('transit_journey', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.thetransitapp.droid');

  /// Opens an existing TransitJourney link without creating a share or changing access.
  factory TransitJourney.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'transitapp.com'}.contains(link.host) ||
        link.pathSegments.where((part) => part.isNotEmpty).isEmpty) {
      throw ArgumentError('Expected an HTTPS TransitJourney destination.');
    }
    return TransitJourney._(link);
  }

  @override
  Uri get fallbackLink => website;
}
