import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x/testing.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('preserves directions in the targeted intent and web URL', () async {
    final action = GoogleMaps.directionsWithStops(
      destination: 'San Francisco',
      origin: 'Mountain View',
      stops: ['San Jose', 'Palo Alto'],
      mode: GoogleMapsTravelMode.walking,
    );
    expect(action.androidIntentOptions.package, 'com.google.android.apps.maps');
    expect(action.androidIntentOptions.data, action.fallbackLink.toString());
    expect(action.fallbackLink.queryParameters['travelmode'], 'walking');
    expect(action.appLink, action.fallbackLink);
    expect(action.fallbackLink.queryParameters['origin'], 'Mountain View');
    expect(action.destination, 'San Francisco');
    for (final host in PlatformType.values) {
      final native = <Uri>[];
      final web = <Uri>[];
      final client = DeeplinkX(
        launcherUtil: FakeLauncher(
          host,
          openNativeUrl: (uri, package) {
            expect(package, isNull);
            native.add(uri);
            return false;
          },
          openIntent: (intent) {
            expect(host, PlatformType.android);
            native.add(Uri.parse(intent.data!));
            return false;
          },
          openUrl: (uri) {
            web.add(uri);
            return true;
          },
        ),
      );
      expect(client.preview(action), [
        if (host == PlatformType.android) DeeplinkRoute.intent,
        if (host == PlatformType.ios) DeeplinkRoute.appLink,
        DeeplinkRoute.web,
      ]);
      expect((await client.launchAction(action)).succeeded, isTrue);
      expect(native, [if (host == PlatformType.android || host == PlatformType.ios) action.fallbackLink]);
      expect(web, [action.fallbackLink]);
    }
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
