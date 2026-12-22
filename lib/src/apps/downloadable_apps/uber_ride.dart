import 'package:deeplink_x/src/core/core.dart';

/// UberRide destination. Confirm the installed edition handles the link.
final class UberRide extends ProviderDestination {
  UberRide._(Uri link)
    : super('uber_ride', link, {PlatformType.android: link, PlatformType.ios: link}, androidPackageName: 'com.ubercab');

  /// Pass both endpoints for review in the passenger app.
  factory UberRide.preview({required Coordinate pickup, required Coordinate destination}) {
    final points = [pickup, destination];
    if (points.any(
      (p) => !p.latitude.isFinite || !p.longitude.isFinite || p.latitude.abs() > 90 || p.longitude.abs() > 180,
    )) {
      throw ArgumentError('Invalid coordinates.');
    }
    return UberRide._(
      Uri.parse('uber://riderequest').replace(
        queryParameters: {
          'pickup[latitude]': pickup.latitude.toString(),
          'pickup[longitude]': pickup.longitude.toString(),
          'dropoff[latitude]': destination.latitude.toString(),
          'dropoff[longitude]': destination.longitude.toString(),
        },
      ),
    );
  }
}
