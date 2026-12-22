import 'package:deeplink_x/src/core/core.dart';

/// TapsiPassenger destination. Confirm the installed edition handles the link.
final class TapsiPassenger extends ProviderDestination implements Fallbackable {
  TapsiPassenger._(Uri link)
    : super('tapsi_passenger', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'taxi.tap30.passenger');

  /// Opens an existing TapsiPassenger link without creating a share or changing access.
  factory TapsiPassenger.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'app.tapsi.cab'}.contains(link.host) ||
        link.pathSegments.where((part) => part.isNotEmpty).isEmpty) {
      throw ArgumentError('Expected an HTTPS TapsiPassenger destination.');
    }
    return TapsiPassenger._(link);
  }

  @override
  Uri get fallbackLink => website;
}
