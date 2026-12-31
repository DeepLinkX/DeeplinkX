import 'package:deeplink_x/deeplink_x.dart';

/// Example entry point for a user-initiated action.
Future<AndroidIntentResult<void>> runExample() => DeeplinkX().androidIntents.viewMap(
  coordinate: const Coordinate(latitude: 51.5, longitude: -0.1),
  label: 'Meet here',
);
