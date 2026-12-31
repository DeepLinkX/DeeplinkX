import 'package:deeplink_x/src/core/core.dart';

/// GaiaGps destination. Uses the target platform’s registered handler.
final class GaiaGps extends ProviderDestination implements Fallbackable {
  GaiaGps._(Uri link)
    : super('gaia_gps', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.trailbehind.android.gaiagps.pro');

  /// Builds the public map destination for GaiaGps.
  factory GaiaGps.openPublicMap({required String shareId}) {
    if (!RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(shareId)) {
      throw ArgumentError('Invalid GaiaGps destination.');
    }
    return GaiaGps._(Uri.parse('https://www.gaiagps.com/public/$shareId/'));
  }

  /// Preserves the provider-issued track link, including its query and fragment.
  /// Only the provider can confirm which item the link resolves to.
  factory GaiaGps.openTrack({required Uri link}) => GaiaGps._issued(link);

  /// Preserves the provider-issued waypoint link, including its query and fragment.
  /// Only the provider can confirm which item the link resolves to.
  factory GaiaGps.openWaypoint({required Uri link}) => GaiaGps._issued(link);

  factory GaiaGps._issued(Uri link) {
    if (!link.isScheme('https') ||
        link.authority != 'www.gaiagps.com' ||
        !RegExp(r'^/public/[a-zA-Z0-9_-]+/?$').hasMatch(link.path) ||
        link.pathSegments.any((segment) => segment.contains(RegExp(r'[\x00-\x1f\x2f\x5c]')))) {
      throw ArgumentError('Expected an issued GaiaGps link.');
    }
    return GaiaGps._(link);
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('gaia_gps', appleId: '1201979492', playListing: true);

  @override
  Uri get fallbackLink => website;
}
