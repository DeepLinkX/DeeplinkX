import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x/testing.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('GoogleMapsGo view respects the package and fallback policy', () async {
    final a = GoogleMapsGo.view(coordinate: const Coordinate(latitude: 35, longitude: 51));
    expect(a.androidIntentOptions.package, 'com.google.android.apps.mapslite');
    expect(a.androidIntentOptions.data, a.appLink.toString());
    expect(a.appLink.scheme, 'https');
    expect(a.fallbackLink.scheme, 'https');
    for (final host in PlatformType.values) {
      final d = DeeplinkX(launcherUtil: FakeLauncher(host));
      final eligible = a.supportedPlatforms.contains(host);
      expect((await d.launchMapViewAction(actions: [a], fallback: DeeplinkFallback.none)).succeeded, eligible);
      expect((await d.launchAction(a)).succeeded, eligible || true);
    }
  });
  test('GoogleMapsGo directionsWithCoords respects the package and fallback policy', () async {
    final a = GoogleMapsGo.directionsWithCoords(destination: const Coordinate(latitude: 35, longitude: 51));
    expect(a.androidIntentOptions.package, 'com.google.android.apps.mapslite');
    expect(a.androidIntentOptions.data, a.appLink.toString());
    expect(a.appLink.scheme, 'https');
    expect(a.fallbackLink.scheme, 'https');
    for (final host in PlatformType.values) {
      final d = DeeplinkX(launcherUtil: FakeLauncher(host));
      final eligible = a.supportedPlatforms.contains(host);
      expect(
        (await d.launchMapDirectionsWithCoordsAction(actions: [a], fallback: DeeplinkFallback.none)).succeeded,
        eligible,
      );
      expect((await d.launchAction(a)).succeeded, eligible || true);
    }
  });
  test('GoogleMapsGo search respects the package and fallback policy', () async {
    final a = GoogleMapsGo.search(query: 'کافه & A');
    expect(a.androidIntentOptions.package, 'com.google.android.apps.mapslite');
    expect(a.androidIntentOptions.data, a.appLink.toString());
    expect(a.appLink.scheme, 'https');
    expect(a.fallbackLink.scheme, 'https');
    for (final host in PlatformType.values) {
      final d = DeeplinkX(launcherUtil: FakeLauncher(host));
      final eligible = a.supportedPlatforms.contains(host);
      expect((await d.launchMapSearchAction(actions: [a], fallback: DeeplinkFallback.none)).succeeded, eligible);
      expect((await d.launchAction(a)).succeeded, eligible || true);
    }
  });
  test('GoogleMapsGo rejects empty searches', () {
    expect(() => GoogleMapsGo.search(query: ' '), throwsArgumentError);
  });
  test('GoogleMapsGo metadata and coordinate validation', () {
    final app = GoogleMapsGo.open();
    expect(app.providerId, 'google_maps_go');
    expect(app.website.toString(), 'https://maps.google.com');
    expect(app.macosBundleIdentifier, isNull);
    expect(app.customScheme, isNull);
    expect(app.storeActions, hasLength(1));
    expect(app.supportedPlatforms.map((p) => p.name), ['android']);
    expect(() => GoogleMapsGo.view(coordinate: const Coordinate(latitude: 91, longitude: 0)), throwsArgumentError);
  });
  test('OsmAndPlus view respects the package and fallback policy', () async {
    final a = OsmAndPlus.view(coordinate: const Coordinate(latitude: 35, longitude: 51));
    expect(a.androidIntentOptions.package, 'net.osmand.plus');
    expect(a.androidIntentOptions.data, a.appLink.toString());
    expect(a.appLink.scheme, 'https');
    expect(a.fallbackLink.scheme, 'https');
    for (final host in PlatformType.values) {
      final d = DeeplinkX(launcherUtil: FakeLauncher(host));
      final eligible = a.supportedPlatforms.contains(host);
      expect((await d.launchMapViewAction(actions: [a], fallback: DeeplinkFallback.none)).succeeded, eligible);
      expect((await d.launchAction(a)).succeeded, eligible || true);
    }
  });
  test('OsmAndPlus directionsWithCoords respects the package and fallback policy', () async {
    final a = OsmAndPlus.directionsWithCoords(destination: const Coordinate(latitude: 35, longitude: 51));
    expect(a.androidIntentOptions.package, 'net.osmand.plus');
    expect(a.androidIntentOptions.data, a.appLink.toString());
    expect(a.appLink.scheme, 'osmand.navigation');
    expect(a.fallbackLink.scheme, 'https');
    for (final host in PlatformType.values) {
      final d = DeeplinkX(launcherUtil: FakeLauncher(host));
      final eligible = a.supportedPlatforms.contains(host);
      expect(
        (await d.launchMapDirectionsWithCoordsAction(actions: [a], fallback: DeeplinkFallback.none)).succeeded,
        eligible,
      );
      expect((await d.launchAction(a)).succeeded, eligible || true);
    }
  });
  test('OsmAndPlus metadata and coordinate validation', () {
    final app = OsmAndPlus.open();
    expect(app.providerId, 'osm_and_plus');
    expect(app.website.toString(), 'https://osmand.net');
    expect(app.macosBundleIdentifier, isNull);
    expect(app.customScheme, isNull);
    expect(app.storeActions, hasLength(1));
    expect(app.supportedPlatforms.map((p) => p.name), ['android']);
    expect(() => OsmAndPlus.view(coordinate: const Coordinate(latitude: 91, longitude: 0)), throwsArgumentError);
  });
  test('PetalMaps view respects the package and fallback policy', () async {
    final a = PetalMaps.view(coordinate: const Coordinate(latitude: 35, longitude: 51));
    expect(a.androidIntentOptions.package, 'com.huawei.maps.app');
    expect(a.androidIntentOptions.data, a.appLink.toString());
    expect(a.appLink.scheme, 'petalmaps');

    for (final host in PlatformType.values) {
      final d = DeeplinkX(launcherUtil: FakeLauncher(host));
      final eligible = a.supportedPlatforms.contains(host);
      expect((await d.launchMapViewAction(actions: [a], fallback: DeeplinkFallback.none)).succeeded, eligible);
      expect((await d.launchAction(a)).succeeded, eligible || false);
    }
  });
  test('PetalMaps directionsWithCoords respects the package and fallback policy', () async {
    final a = PetalMaps.directionsWithCoords(
      destination: const Coordinate(latitude: 35, longitude: 51),
      origin: const Coordinate(latitude: 36, longitude: 52),
    );
    expect(a.androidIntentOptions.package, 'com.huawei.maps.app');
    expect(a.androidIntentOptions.data, a.appLink.toString());
    expect(a.appLink.scheme, 'petalmaps');
    expect(a.fallbackLink.scheme, 'https');
    for (final host in PlatformType.values) {
      final d = DeeplinkX(launcherUtil: FakeLauncher(host));
      final eligible = a.supportedPlatforms.contains(host);
      expect(
        (await d.launchMapDirectionsWithCoordsAction(actions: [a], fallback: DeeplinkFallback.none)).succeeded,
        eligible,
      );
      expect((await d.launchAction(a)).succeeded, eligible || true);
    }
  });
  test('PetalMaps route preserves endpoints', () {
    final uri = PetalMaps.directionsWithCoords(
      destination: const Coordinate(latitude: 35, longitude: 51),
      origin: const Coordinate(latitude: 36, longitude: 52),
    ).appLink;
    expect(uri.queryParameters['saddr'], '36.0,52.0');
    expect(uri.queryParameters['daddr'], '35.0,51.0');
  });
  test('PetalMaps search respects the package and fallback policy', () async {
    final a = PetalMaps.search(query: 'کافه & A');
    expect(a.androidIntentOptions.package, 'com.huawei.maps.app');
    expect(a.androidIntentOptions.data, a.appLink.toString());
    expect(a.appLink.scheme, 'petalmaps');

    for (final host in PlatformType.values) {
      final d = DeeplinkX(launcherUtil: FakeLauncher(host));
      final eligible = a.supportedPlatforms.contains(host);
      expect((await d.launchMapSearchAction(actions: [a], fallback: DeeplinkFallback.none)).succeeded, eligible);
      expect((await d.launchAction(a)).succeeded, eligible || false);
    }
  });
  test('PetalMaps rejects empty searches', () {
    expect(() => PetalMaps.search(query: ' '), throwsArgumentError);
  });
  test('PetalMaps metadata and coordinate validation', () {
    final app = PetalMaps.open();
    expect(app.providerId, 'petal_maps');
    expect(app.website.toString(), 'https://www.petalmaps.com');
    expect(app.macosBundleIdentifier, isNull);
    expect(app.customScheme, isNull);
    expect(app.storeActions, hasLength(1));
    expect(app.supportedPlatforms.map((p) => p.name), ['android']);
    expect(() => PetalMaps.view(coordinate: const Coordinate(latitude: 91, longitude: 0)), throwsArgumentError);
  });
  test('MapsMe view respects the package and fallback policy', () async {
    final a = MapsMe.view(coordinate: const Coordinate(latitude: 35, longitude: 51), label: 'A & B');
    expect(a.androidIntentOptions.package, 'com.mapswithme.maps.pro');
    expect(a.androidIntentOptions.data, a.appLink.toString());
    expect(a.appLink.scheme, 'mapsme');

    for (final host in PlatformType.values) {
      final d = DeeplinkX(launcherUtil: FakeLauncher(host));
      final eligible = a.supportedPlatforms.contains(host);
      expect((await d.launchMapViewAction(actions: [a], fallback: DeeplinkFallback.none)).succeeded, eligible);
      expect((await d.launchAction(a)).succeeded, eligible || false);
    }
  });
  test('MapsMe encodes the label', () {
    expect(
      MapsMe.view(
        coordinate: const Coordinate(latitude: 35, longitude: 51),
        label: 'A & B',
      ).appLink.queryParameters['n'],
      'A & B',
    );
  });
  test('MapsMe directionsWithCoords respects the package and fallback policy', () async {
    final a = MapsMe.directionsWithCoords(
      destination: const Coordinate(latitude: 35, longitude: 51),
      origin: const Coordinate(latitude: 36, longitude: 52),
    );
    expect(a.androidIntentOptions.package, 'com.mapswithme.maps.pro');
    expect(a.androidIntentOptions.data, a.appLink.toString());
    expect(a.appLink.scheme, 'mapsme');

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
  test('MapsMe route preserves endpoints', () {
    final uri = MapsMe.directionsWithCoords(
      destination: const Coordinate(latitude: 35, longitude: 51),
      origin: const Coordinate(latitude: 36, longitude: 52),
    ).appLink;
    expect(uri.queryParameters['sll'], '36.0,52.0');
    expect(uri.queryParameters['dll'], '35.0,51.0');
  });
  test('MapsMe metadata and coordinate validation', () {
    final app = MapsMe.open();
    expect(app.providerId, 'maps_me');
    expect(app.website.toString(), 'https://maps.me');
    expect(app.macosBundleIdentifier, isNull);
    expect(app.customScheme, 'mapsme');
    expect(app.storeActions, hasLength(2));
    expect(app.supportedPlatforms.map((p) => p.name), ['android', 'ios']);
    expect(() => MapsMe.view(coordinate: const Coordinate(latitude: 91, longitude: 0)), throwsArgumentError);
  });
}
