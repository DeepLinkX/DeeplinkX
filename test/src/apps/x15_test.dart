import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x/testing.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Balad view respects the package and fallback policy', () async {
    final a = Balad.view(coordinate: const Coordinate(latitude: 35, longitude: 51));
    expect(a.androidIntentOptions.package, 'com.baladmaps');
    expect(a.androidIntentOptions.data, a.appLink.toString());
    expect(a.appLink.scheme, 'geo');

    for (final host in PlatformType.values) {
      final d = DeeplinkX(launcherUtil: FakeLauncher(host));
      final eligible = a.supportedPlatforms.contains(host);
      expect((await d.launchMapViewAction(actions: [a], fallback: DeeplinkFallback.none)).succeeded, eligible);
      expect((await d.launchAction(a)).succeeded, eligible || false);
    }
  });
  test('Balad directionsWithCoords respects the package and fallback policy', () async {
    final a = Balad.directionsWithCoords(destination: const Coordinate(latitude: 35, longitude: 51));
    expect(a.androidIntentOptions.package, 'com.baladmaps');
    expect(a.androidIntentOptions.data, a.appLink.toString());
    expect(a.appLink.scheme, 'google.navigation');

    for (final host in PlatformType.values) {
      final d = DeeplinkX(launcherUtil: FakeLauncher(host));
      final eligible = a.supportedPlatforms.contains(host);
      expect(
        (await d.launchMapDirectionsWithCoordsAction(actions: [a], fallback: DeeplinkFallback.none)).succeeded,
        eligible,
      );
      expect((await d.launchAction(a)).succeeded, eligible || false);
    }
  });
  test('Balad search respects the package and fallback policy', () async {
    final a = Balad.search(query: 'کافه & A');
    expect(a.androidIntentOptions.package, 'com.baladmaps');
    expect(a.androidIntentOptions.data, a.appLink.toString());
    expect(a.appLink.scheme, 'geo');

    for (final host in PlatformType.values) {
      final d = DeeplinkX(launcherUtil: FakeLauncher(host));
      final eligible = a.supportedPlatforms.contains(host);
      expect((await d.launchMapSearchAction(actions: [a], fallback: DeeplinkFallback.none)).succeeded, eligible);
      expect((await d.launchAction(a)).succeeded, eligible || false);
    }
  });
  test('Balad rejects empty searches', () {
    expect(() => Balad.search(query: ' '), throwsArgumentError);
  });
  test('Balad metadata and coordinate validation', () {
    final app = Balad.open();
    expect(app.providerId, 'balad');
    expect(app.website.toString(), 'https://balad.ir');
    expect(app.macosBundleIdentifier, isNull);
    expect(app.customScheme, isNull);
    expect(app.storeActions, hasLength(1));
    expect(app.supportedPlatforms.map((p) => p.name), ['android']);
    expect(() => Balad.view(coordinate: const Coordinate(latitude: 91, longitude: 0)), throwsArgumentError);
  });
}
