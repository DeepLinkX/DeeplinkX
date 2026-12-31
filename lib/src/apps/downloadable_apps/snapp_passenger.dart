import 'package:deeplink_x/src/core/core.dart';

/// SnappPassenger destination. Uses the target platform’s registered handler.
final class SnappPassenger extends ProviderDestination implements Fallbackable {
  SnappPassenger._(Uri link)
    : super('snapp_passenger', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'cab.snapp.passenger');

  /// Opens an existing SnappPassenger link without creating a share or changing access.
  factory SnappPassenger.openRidePreview({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'app.snapp.taxi'}.contains(link.host) ||
        link.pathSegments.length != 2 ||
        link.pathSegments.first != 'ride' ||
        !RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(link.pathSegments.last)) {
      throw ArgumentError('Expected an HTTPS SnappPassenger destination.');
    }
    return SnappPassenger._(link);
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('snapp_passenger');

  @override
  Uri get fallbackLink => website;
}
