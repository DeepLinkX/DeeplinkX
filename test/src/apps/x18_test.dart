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
  test('invalid TruckerPath input', () {
    expect(
      () => TruckerPath.navigate(
        confirmed: true,
        start: const Coordinate(latitude: double.nan, longitude: 51),
        destination: const Coordinate(latitude: 36, longitude: 52),
        via: [
          const Coordinate(latitude: double.nan, longitude: 51),
          const Coordinate(latitude: 36, longitude: 52),
        ],
      ),
      throwsArgumentError,
    );
  });
  test('confirmation and Android keys', () {
    expect(
      () => TruckerPath.navigate(confirmed: false, destination: const Coordinate(latitude: 35, longitude: 51)),
      throwsArgumentError,
    );
    expect(
      TruckerPath.navigate(
        confirmed: true,
        start: const Coordinate(latitude: 35, longitude: 51),
        destination: const Coordinate(latitude: 36, longitude: 52),
        via: [const Coordinate(latitude: 35, longitude: 51), const Coordinate(latitude: 36, longitude: 52)],
      ).nativeLinks[PlatformType.android]!.queryParameters.keys,
      ['s_addr', 'd_addr', 'p_addr'],
    );
  });
  test('TruckerPath.navigate preserves the target and policy on every host', () async {
    final a = TruckerPath.navigate(
      confirmed: true,
      start: const Coordinate(latitude: 35, longitude: 51),
      destination: const Coordinate(latitude: 36, longitude: 52),
      via: [const Coordinate(latitude: 35, longitude: 51), const Coordinate(latitude: 36, longitude: 52)],
    );
    final web = Uri.parse(
      'truckerpath://cal_route?saddr=35.0%2C51.0&daddr=36.0%2C52.0&paddr=35.0%2C51.0%7C36.0%2C52.0',
    );
    expect(a.website, web);
    expect(a.providerId, isNotEmpty);
    expect(a.androidPackageName, 'com.sixdays.truckerpath');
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
        expect(target, 'com.sixdays.truckerpath');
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
}
