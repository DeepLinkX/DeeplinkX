import 'package:deeplink_x/src/core/core.dart';

/// TapsiPassenger destination. Uses the target platform’s registered handler.
final class TapsiPassenger extends ProviderDestination implements Fallbackable {
  TapsiPassenger._(Uri link)
    : super('tapsi_passenger', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'taxi.tap30.passenger');

  /// Opens an existing TapsiPassenger link without creating a share or changing access.
  factory TapsiPassenger.openRidePreview({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'app.tapsi.cab'}.contains(link.host) ||
        link.pathSegments.length != 2 ||
        link.pathSegments.first != 'ride' ||
        !RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(link.pathSegments.last)) {
      throw ArgumentError('Expected an HTTPS TapsiPassenger destination.');
    }
    return TapsiPassenger._(link);
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('tapsi_passenger');

  @override
  Uri get fallbackLink => website;
}
