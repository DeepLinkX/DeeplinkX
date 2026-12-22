import 'package:deeplink_x/deeplink_x.dart';

/// Invoke from a user gesture with the appropriate inputs.
Future<void> showExample() async {
  await DeeplinkX().launchAction(GoogleMapsGo.view(coordinate: const Coordinate(latitude: 35, longitude: 51)));
  await DeeplinkX().launchAction(
    GoogleMapsGo.directionsWithCoords(destination: const Coordinate(latitude: 35, longitude: 51)),
  );
  await DeeplinkX().launchAction(GoogleMapsGo.search(query: 'کافه & A'));
}
