import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('preserves directions in the targeted intent and web URL', () {
    final action = GoogleMaps.directionsWithStops(
      destination: 'San Francisco',
      origin: 'Mountain View',
      stops: ['San Jose', 'Palo Alto'],
      mode: GoogleMapsTravelMode.walking,
    );
    expect(action.androidIntentOptions.package, 'com.google.android.apps.maps');
    expect(action.androidIntentOptions.data, action.fallbackLink.toString());
    expect(action.fallbackLink.queryParameters['travelmode'], 'walking');
    expect(action.appLink, isNull);
    expect(action.fallbackLink.queryParameters['origin'], 'Mountain View');
    expect(action.destination, 'San Francisco');
    expect(DeeplinkX(platformType: PlatformType.ios).preview(action), [DeeplinkRoute.web]);
    expect(action.fallbackLink.queryParameters['waypoints'], 'San Jose|Palo Alto');
    for (final stops in [
      <String>[],
      ['A|B'],
      ['1', '2', '3', '4'],
    ]) {
      expect(() => GoogleMaps.directionsWithStops(destination: 'B', stops: stops), throwsArgumentError);
    }
    expect(() => GoogleMaps.directionsWithStops(destination: '', stops: ['A']), throwsArgumentError);
    expect(() => GoogleMaps.directionsWithStops(destination: 'a' * 2049, stops: ['A']), throwsArgumentError);
  });
}
