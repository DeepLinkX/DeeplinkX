import 'package:deeplink_x/deeplink_x.dart';

/// Invoke from a user gesture with the appropriate inputs.
Future<void> showExample() async {
  await DeeplinkX().launchAction(
    OrganicMaps.view(coordinate: const Coordinate(latitude: 35, longitude: 51), label: 'A & B'),
  );
  await DeeplinkX().launchAction(
    OrganicMaps.directionsWithCoords(
      destination: const Coordinate(latitude: 35, longitude: 51),
      origin: const Coordinate(latitude: 36, longitude: 52),
    ),
  );
  await DeeplinkX().launchAction(OrganicMaps.search(query: 'کافه & A'));
}
