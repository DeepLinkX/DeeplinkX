import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x/testing.dart';
import 'package:flutter_test/flutter_test.dart';

final class _Probe extends ProviderDestination {
  _Probe()
    : super('probe', Uri.https('example.org'), {
        PlatformType.android: Uri.parse('demo://native'),
        PlatformType.ios: Uri.https('example.org', '/test'),
        PlatformType.linux: Uri.parse('demo://native'),
      }, androidPackageName: 'org.example');
}

void main() {
  test('direct dispatch does not require visibility and never retries a browser as native', () async {
    final probe = _Probe();
    expect(probe.customScheme, isNull);
    expect(probe.macosBundleIdentifier, isNull);
    expect(probe.website.host, 'example.org');
    expect(probe.providerId, 'probe');
    for (final p in PlatformType.values) {
      final d = DeeplinkX(launcherUtil: FakeLauncher(p, installed: (_) => false));
      expect((await d.launchAction(probe)).succeeded, probe.nativeLinks.containsKey(p));
    }
  });
  test('invalid UberRide input', () {
    expect(
      () => UberRide.preview(
        pickup: const Coordinate(latitude: double.nan, longitude: 51),
        destination: const Coordinate(latitude: 36, longitude: 52),
      ),
      throwsArgumentError,
    );
  });
  test('UberRide.preview preserves the target and policy on every host', () async {
    final a = UberRide.preview(
      pickup: const Coordinate(latitude: 35, longitude: 51),
      destination: const Coordinate(latitude: 36, longitude: 52),
    );
    final web = Uri.parse(
      'uber://riderequest?pickup%5Blatitude%5D=35.0&pickup%5Blongitude%5D=51.0&dropoff%5Blatitude%5D=36.0&dropoff%5Blongitude%5D=52.0',
    );
    expect(a.website, web);
    expect(a.providerId, isNotEmpty);
    expect(a.androidPackageName, 'com.ubercab');
    expect(a.supportedPlatforms, unorderedEquals(<PlatformType>[PlatformType.android, PlatformType.ios]));
    for (final p in PlatformType.values) {
      final opened = <Uri>[];
      final events = <DeeplinkObservation>[];
      String? target;
      var accept = false;
      final d = DeeplinkX(
        launcherUtil: FakeLauncher(
          p,
          installed: (_) => false,
          openNativeUrl: (uri, pkg) {
            opened.add(uri);
            target = pkg;
            return accept;
          },
          openIntent: (opt) {
            opened.add(Uri.parse(opt.data!));
            target = opt.package;
            return accept;
          },
          openUrl: (uri) {
            opened.add(uri);
            return accept;
          },
        ),
        onAttempt: events.add,
      );
      final native = a.nativeLinks[p];
      expect(d.webLink(a), isNull);
      expect(d.preview(a, fallback: DeeplinkFallback.none), hasLength(native == null ? 0 : 1));
      expect(opened, isEmpty);
      expect((await d.launchAction(a, fallback: DeeplinkFallback.none)).succeeded, isFalse);
      expect(opened, [?native]);
      if (p == PlatformType.android && native != null) {
        expect(target, 'com.ubercab');
      }
      opened.clear();
      accept = true;
      expect((await d.launchAction(a)).succeeded, native != null || false);
      expect(opened, [?native]);
      for (final e in events) {
        expect(e.providerId, a.providerId);
      }
    }
  });
  test('invalid LyftRide input', () {
    expect(
      () => LyftRide.preview(
        pickup: const Coordinate(latitude: double.nan, longitude: 51),
        destination: const Coordinate(latitude: 36, longitude: 52),
      ),
      throwsArgumentError,
    );
  });
  test('ride type', () {
    expect(
      () => LyftRide.preview(
        pickup: const Coordinate(latitude: 35, longitude: 51),
        destination: const Coordinate(latitude: 36, longitude: 52),
        rideType: '',
      ),
      throwsArgumentError,
    );
  });
  test('LyftRide.preview preserves the target and policy on every host', () async {
    final a = LyftRide.preview(
      pickup: const Coordinate(latitude: 35, longitude: 51),
      destination: const Coordinate(latitude: 36, longitude: 52),
    );
    final web = Uri.parse(
      'https://ride.lyft.com/u?id=lyft&pickup%5Blatitude%5D=35.0&pickup%5Blongitude%5D=51.0&destination%5Blatitude%5D=36.0&destination%5Blongitude%5D=52.0',
    );
    expect(a.website, web);
    expect(a.providerId, isNotEmpty);
    expect(a.androidPackageName, 'me.lyft.android');
    expect(a.supportedPlatforms, unorderedEquals(<PlatformType>[PlatformType.android, PlatformType.ios]));
    for (final p in PlatformType.values) {
      final opened = <Uri>[];
      final events = <DeeplinkObservation>[];
      String? target;
      var accept = false;
      final d = DeeplinkX(
        launcherUtil: FakeLauncher(
          p,
          installed: (_) => false,
          openNativeUrl: (uri, pkg) {
            opened.add(uri);
            target = pkg;
            return accept;
          },
          openIntent: (opt) {
            opened.add(Uri.parse(opt.data!));
            target = opt.package;
            return accept;
          },
          openUrl: (uri) {
            opened.add(uri);
            return accept;
          },
        ),
        onAttempt: events.add,
      );
      final native = a.nativeLinks[p];
      expect(d.webLink(a), web);
      expect(d.preview(a, fallback: DeeplinkFallback.none), hasLength(native == null ? 0 : 1));
      expect(opened, isEmpty);
      expect((await d.launchAction(a, fallback: DeeplinkFallback.none)).succeeded, isFalse);
      expect(opened, [?native]);
      if (p == PlatformType.android && native != null) {
        expect(target, 'me.lyft.android');
      }
      opened.clear();
      accept = true;
      expect((await d.launchAction(a)).succeeded, native != null || true);
      expect(opened, [?native, if (native == null) web]);
      for (final e in events) {
        expect(e.providerId, a.providerId);
      }
    }
  });
}
