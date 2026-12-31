import 'package:deeplink_x/src/core/core.dart';

/// LyftRide destination. Uses the target platform’s registered handler.
final class LyftRide extends ProviderDestination implements Fallbackable {
  LyftRide._(Uri link)
    : super('lyft_ride', link, {
        PlatformType.android: link.replace(scheme: 'lyft', host: 'ridetype', path: ''),
        PlatformType.ios: link.replace(scheme: 'lyft', host: 'ridetype', path: ''),
      }, androidPackageName: 'me.lyft.android');

  /// Pass both endpoints for review in the passenger app.
  factory LyftRide.preview({required Coordinate pickup, required Coordinate destination, String rideType = 'lyft'}) {
    final points = [pickup, destination];
    if (points.any(
      (p) => !p.latitude.isFinite || !p.longitude.isFinite || p.latitude.abs() > 90 || p.longitude.abs() > 180,
    )) {
      throw ArgumentError('Invalid coordinates.');
    }
    if (rideType.trim().isEmpty) {
      throw ArgumentError('Missing ride type.');
    }
    return LyftRide._(
      Uri.parse('https://ride.lyft.com/u').replace(
        queryParameters: {
          'id': rideType,
          'pickup[latitude]': pickup.latitude.toString(),
          'pickup[longitude]': pickup.longitude.toString(),
          'destination[latitude]': destination.latitude.toString(),
          'destination[longitude]': destination.longitude.toString(),
        },
      ),
    );
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('lyft_ride', appleId: '529379082', playListing: true);

  @override
  Uri get fallbackLink => website;
}
