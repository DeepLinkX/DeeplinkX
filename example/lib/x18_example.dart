import 'package:deeplink_x/deeplink_x.dart';

/// Invoke from a user gesture with the appropriate inputs.
Future<void> showExample() async {
  await DeeplinkX().launchAction(
    TruckerPath.navigate(
      confirmed: true,
      start: const Coordinate(latitude: 35, longitude: 51),
      destination: const Coordinate(latitude: 36, longitude: 52),
      via: [const Coordinate(latitude: 35, longitude: 51), const Coordinate(latitude: 36, longitude: 52)],
    ),
  );
}
