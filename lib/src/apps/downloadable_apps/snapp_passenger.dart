import 'package:deeplink_x/src/core/core.dart';

/// SnappPassenger destination. Confirm the installed edition handles the link.
final class SnappPassenger extends ProviderDestination implements Fallbackable {
  SnappPassenger._(Uri link)
    : super('snapp_passenger', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'cab.snapp.passenger');

  /// Opens an existing SnappPassenger link without creating a share or changing access.
  factory SnappPassenger.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'app.snapp.taxi'}.contains(link.host) ||
        link.pathSegments.where((part) => part.isNotEmpty).isEmpty) {
      throw ArgumentError('Expected an HTTPS SnappPassenger destination.');
    }
    return SnappPassenger._(link);
  }

  @override
  Uri get fallbackLink => website;
}
