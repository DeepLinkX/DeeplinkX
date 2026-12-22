import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('preserves directions in the targeted intent and web URL', () {
    final action = GoogleMaps.navigate(destination: 'San Francisco', mode: GoogleMapsTravelMode.walking);
    expect(action.androidIntentOptions.package, 'com.google.android.apps.maps');
    expect(action.androidIntentOptions.data, action.fallbackLink.toString());
    expect(action.fallbackLink.queryParameters['travelmode'], 'walking');
    expect(action.appLink, isNull);
    expect(action.destination, 'San Francisco');
    expect(DeeplinkX(platformType: PlatformType.ios).preview(action), [DeeplinkRoute.web]);
    expect(action.fallbackLink.queryParameters['dir_action'], 'navigate');
    expect(() => GoogleMaps.navigate(destination: ''), throwsArgumentError);
    expect(() => GoogleMaps.navigate(destination: 'a' * 2049), throwsArgumentError);
  });
}
