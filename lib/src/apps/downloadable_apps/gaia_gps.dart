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

  @override
  Uri get fallbackLink => website;
}
