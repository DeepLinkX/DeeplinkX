import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x/testing.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('MagicEarth view respects the package and fallback policy', () async {
    final a = MagicEarth.view(coordinate: const Coordinate(latitude: 35, longitude: 51));
    expect(a.androidIntentOptions.package, 'com.generalmagic.magicearth');
    expect(a.androidIntentOptions.data, a.appLink.toString());
    expect(a.appLink.scheme, 'geo');

    for (final host in PlatformType.values) {
      final d = DeeplinkX(launcherUtil: FakeLauncher(host));
      final eligible = a.supportedPlatforms.contains(host);
      expect((await d.launchMapViewAction(actions: [a], fallback: DeeplinkFallback.none)).succeeded, eligible);
      expect((await d.launchAction(a)).succeeded, eligible || false);
    }
  });
  test('MagicEarth directionsWithCoords respects the package and fallback policy', () async {
    final a = MagicEarth.directionsWithCoords(destination: const Coordinate(latitude: 35, longitude: 51));
    expect(a.androidIntentOptions.package, 'com.generalmagic.magicearth');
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
  test('MagicEarth metadata and coordinate validation', () {
    final app = MagicEarth.open();
    expect(app.providerId, 'magic_earth');
    expect(app.website.toString(), 'https://www.magicearth.com');
    expect(app.macosBundleIdentifier, isNull);
    expect(app.customScheme, isNull);
    expect(app.storeActions, hasLength(1));
    expect(app.supportedPlatforms.map((p) => p.name), ['android']);
    expect(() => MagicEarth.view(coordinate: const Coordinate(latitude: 91, longitude: 0)), throwsArgumentError);
  });
  test('Flitsmeister view respects the package and fallback policy', () async {
    final a = Flitsmeister.view(coordinate: const Coordinate(latitude: 35, longitude: 51));
    expect(a.androidIntentOptions.package, 'nl.flitsmeister');
    expect(a.androidIntentOptions.data, a.appLink.toString());
    expect(a.appLink.scheme, 'geo');

    for (final host in PlatformType.values) {
      final d = DeeplinkX(launcherUtil: FakeLauncher(host));
      final eligible = a.supportedPlatforms.contains(host);
      expect((await d.launchMapViewAction(actions: [a], fallback: DeeplinkFallback.none)).succeeded, eligible);
      expect((await d.launchAction(a)).succeeded, eligible || false);
    }
  });
  test('Flitsmeister directionsWithCoords respects the package and fallback policy', () async {
    final a = Flitsmeister.directionsWithCoords(destination: const Coordinate(latitude: 35, longitude: 51));
    expect(a.androidIntentOptions.package, 'nl.flitsmeister');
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
  test('Flitsmeister metadata and coordinate validation', () {
    final app = Flitsmeister.open();
    expect(app.providerId, 'flitsmeister');
    expect(app.website.toString(), 'https://www.flitsmeister.nl');
    expect(app.macosBundleIdentifier, isNull);
    expect(app.customScheme, isNull);
    expect(app.storeActions, hasLength(1));
    expect(app.supportedPlatforms.map((p) => p.name), ['android']);
    expect(() => Flitsmeister.view(coordinate: const Coordinate(latitude: 91, longitude: 0)), throwsArgumentError);
  });
  test('place id with a required text fallback', () {
    expect(() => GoogleMaps.searchPlace(query: ' ', placeId: 'x'), throwsArgumentError);
    final a = GoogleMaps.searchPlace(query: 'A & B', placeId: 'abcd');
    expect(a.appLink.queryParameters, {'api': '1', 'query': 'A & B', 'query_place_id': 'abcd'});
    expect(a.androidIntentOptions.package, GoogleMaps.open().androidPackageName);
  });
}
