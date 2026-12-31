import 'package:deeplink_x/deeplink_x.dart';

/// Invoke from a user gesture with the appropriate inputs.
Future<void> showExample() async {
  await DeeplinkX().launchAction(
    UberRide.preview(
      pickup: const Coordinate(latitude: 35, longitude: 51),
      destination: const Coordinate(latitude: 36, longitude: 52),
    ),
  );
}
