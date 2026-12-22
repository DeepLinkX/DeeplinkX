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
  test('GaiaGps rejects lookalikes and embedded credentials', () {
    for (final value in [
      'https://evil.example/x',
      'http://www.gaiagps.com/a',
      'https://user@www.gaiagps.com/a',
      'https://www.gaiagps.com:8443/a',
      'https://www.gaiagps.com/',
    ]) {
      expect(() => GaiaGps.openLink(link: Uri.parse(value)), throwsArgumentError);
    }
  });
  test('GaiaGps.openLink preserves the target and policy on every host', () async {
    final a = GaiaGps.openLink(link: Uri.parse('https://www.gaiagps.com/public/example/'));
    final web = Uri.parse('https://www.gaiagps.com/public/example/');
    expect(a.website, web);
    expect(a.providerId, isNotEmpty);
    expect(a.androidPackageName, 'com.trailbehind.android.gaiagps.pro');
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
        expect(target, 'com.trailbehind.android.gaiagps.pro');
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
  test('Strava rejects lookalikes and embedded credentials', () {
    for (final value in [
      'https://evil.example/x',
      'http://www.strava.com/a',
      'https://user@www.strava.com/a',
      'https://www.strava.com:8443/a',
      'https://www.strava.com/',
    ]) {
      expect(() => Strava.openLink(link: Uri.parse(value)), throwsArgumentError);
    }
  });
  test('Strava.openLink preserves the target and policy on every host', () async {
    final a = Strava.openLink(link: Uri.parse('https://www.strava.com/routes/1234'));
    final web = Uri.parse('https://www.strava.com/routes/1234');
    expect(a.website, web);
    expect(a.providerId, isNotEmpty);
    expect(a.androidPackageName, 'com.strava');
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
        expect(target, 'com.strava');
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
