import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x/testing.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('OrganicMaps view respects the package and fallback policy', () async {
    final a = OrganicMaps.view(coordinate: const Coordinate(latitude: 35, longitude: 51), label: 'A & B');
    expect(a.androidIntentOptions.package, 'app.organicmaps');
    expect(a.androidIntentOptions.data, a.appLink.toString());
    expect(a.appLink.scheme, 'om');
    expect(a.fallbackLink.scheme, 'https');
    for (final host in PlatformType.values) {
      final d = DeeplinkX(launcherUtil: FakeLauncher(host));
      final eligible = a.supportedPlatforms.contains(host);
      expect((await d.launchMapViewAction(actions: [a], fallback: DeeplinkFallback.none)).succeeded, eligible);
      expect((await d.launchAction(a)).succeeded, eligible || true);
    }
  });
  test('OrganicMaps encodes the label', () {
    expect(
      OrganicMaps.view(
        coordinate: const Coordinate(latitude: 35, longitude: 51),
        label: 'A & B',
      ).appLink.queryParameters['n'],
      'A & B',
    );
  });
  test('OrganicMaps directionsWithCoords respects the package and fallback policy', () async {
    final a = OrganicMaps.directionsWithCoords(
      destination: const Coordinate(latitude: 35, longitude: 51),
      origin: const Coordinate(latitude: 36, longitude: 52),
    );
    expect(a.androidIntentOptions.package, 'app.organicmaps');
    expect(a.androidIntentOptions.data, a.appLink.toString());
    expect(a.appLink.scheme, 'om');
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
  test('OrganicMaps route preserves endpoints', () {
    final uri = OrganicMaps.directionsWithCoords(
      destination: const Coordinate(latitude: 35, longitude: 51),
      origin: const Coordinate(latitude: 36, longitude: 52),
    ).appLink;
    expect(uri.queryParameters['sll'], '36.0,52.0');
    expect(uri.queryParameters['dll'], '35.0,51.0');
  });
  test('OrganicMaps search respects the package and fallback policy', () async {
    final a = OrganicMaps.search(query: 'کافه & A');
    expect(a.androidIntentOptions.package, 'app.organicmaps');
    expect(a.androidIntentOptions.data, a.appLink.toString());
    expect(a.appLink.scheme, 'om');
    expect(a.fallbackLink.scheme, 'https');
    for (final host in PlatformType.values) {
      final d = DeeplinkX(launcherUtil: FakeLauncher(host));
      final eligible = a.supportedPlatforms.contains(host);
      expect((await d.launchMapSearchAction(actions: [a], fallback: DeeplinkFallback.none)).succeeded, eligible);
      expect((await d.launchAction(a)).succeeded, eligible || true);
    }
  });
  test('OrganicMaps rejects empty searches', () {
    expect(() => OrganicMaps.search(query: ' '), throwsArgumentError);
  });
  test('OrganicMaps metadata and coordinate validation', () {
    final app = OrganicMaps.open();
    expect(app.providerId, 'organic_maps');
    expect(app.website.toString(), 'https://organicmaps.app');
    expect(app.macosBundleIdentifier, isNull);
    expect(app.customScheme, 'om');
    expect(app.storeActions, hasLength(2));
    expect(app.supportedPlatforms.map((p) => p.name), ['android', 'ios']);
    expect(() => OrganicMaps.view(coordinate: const Coordinate(latitude: 91, longitude: 0)), throwsArgumentError);
  });
  test('OpenStreetMap preserves pin, object and route', () {
    const a = Coordinate(latitude: 35, longitude: 51);
    expect(const OpenStreetMap().marker(coordinate: a).fragment, 'map=15/35.0/51.0');
    expect(() => const OpenStreetMap().marker(coordinate: a, zoom: 21), throwsArgumentError);
    expect(const OpenStreetMap().object(type: 'way', id: 10).path, '/way/10');
    expect(() => const OpenStreetMap().object(type: 'way', id: 0), throwsArgumentError);
    expect(
      const OpenStreetMap()
          .directionsWithCoords(origin: a, destination: const Coordinate(latitude: 36, longitude: 52))
          .queryParameters['route'],
      '35.0,51.0;36.0,52.0',
    );
  });
}
