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
  test('SibApp rejects lookalikes and embedded credentials', () {
    for (final value in [
      'https://evil.example/x',
      'http://sibapp.com/a',
      'https://user@sibapp.com/a',
      'https://sibapp.com:8443/a',
      'https://sibapp.com/',
    ]) {
      expect(() => SibApp.openLink(link: Uri.parse(value)), throwsArgumentError);
    }
  });
  test('SibApp.openLink preserves the target and policy on every host', () async {
    final a = SibApp.openLink(link: Uri.parse('https://sibapp.com/applications/example'));
    final web = Uri.parse('https://sibapp.com/applications/example');
    expect(a.website, web);
    expect(a.providerId, isNotEmpty);
    expect(a.androidPackageName, isNull);
    expect(a.supportedPlatforms, unorderedEquals(<PlatformType>[PlatformType.ios]));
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
        expect(target, isNull);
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
  test('SibApp store redirection respects host', () async {
    final a = SibApp.openLink(link: Uri.parse('https://sibapp.com/applications/example'));
    for (final p in PlatformType.values) {
      final d = DeeplinkX(launcherUtil: FakeLauncher(p));
      final active = p == a.platform && a.nativeLinks.containsKey(p);
      expect(d.previewStores([a]), active ? [DeeplinkRoute.store] : <DeeplinkRoute>[]);
      expect((await d.redirectToStore(storeActions: [a])).succeeded, active);
    }
  });
  test('Sibche rejects lookalikes and embedded credentials', () {
    for (final value in [
      'https://evil.example/x',
      'http://sibche.com/a',
      'https://user@sibche.com/a',
      'https://sibche.com:8443/a',
      'https://sibche.com/',
    ]) {
      expect(() => Sibche.openLink(link: Uri.parse(value)), throwsArgumentError);
    }
  });
  test('Sibche.openLink preserves the target and policy on every host', () async {
    final a = Sibche.openLink(link: Uri.parse('https://sibche.com/applications/example'));
    final web = Uri.parse('https://sibche.com/applications/example');
    expect(a.website, web);
    expect(a.providerId, isNotEmpty);
    expect(a.androidPackageName, isNull);
    expect(a.supportedPlatforms, unorderedEquals(<PlatformType>[PlatformType.ios]));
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
        expect(target, isNull);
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
  test('Sibche store redirection respects host', () async {
    final a = Sibche.openLink(link: Uri.parse('https://sibche.com/applications/example'));
    for (final p in PlatformType.values) {
      final d = DeeplinkX(launcherUtil: FakeLauncher(p));
      final active = p == a.platform && a.nativeLinks.containsKey(p);
      expect(d.previewStores([a]), active ? [DeeplinkRoute.store] : <DeeplinkRoute>[]);
      expect((await d.redirectToStore(storeActions: [a])).succeeded, active);
    }
  });
  test('Anardoni rejects lookalikes and embedded credentials', () {
    for (final value in [
      'https://evil.example/x',
      'http://anardoni.com/a',
      'https://user@anardoni.com/a',
      'https://anardoni.com:8443/a',
      'https://anardoni.com/',
    ]) {
      expect(() => Anardoni.openLink(link: Uri.parse(value)), throwsArgumentError);
    }
  });
  test('Anardoni.openLink preserves the target and policy on every host', () async {
    final a = Anardoni.openLink(link: Uri.parse('https://anardoni.com/ios/app/example'));
    final web = Uri.parse('https://anardoni.com/ios/app/example');
    expect(a.website, web);
    expect(a.providerId, isNotEmpty);
    expect(a.androidPackageName, isNull);
    expect(a.supportedPlatforms, unorderedEquals(<PlatformType>[PlatformType.ios]));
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
        expect(target, isNull);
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
  test('Anardoni store redirection respects host', () async {
    final a = Anardoni.openLink(link: Uri.parse('https://anardoni.com/ios/app/example'));
    for (final p in PlatformType.values) {
      final d = DeeplinkX(launcherUtil: FakeLauncher(p));
      final active = p == a.platform && a.nativeLinks.containsKey(p);
      expect(d.previewStores([a]), active ? [DeeplinkRoute.store] : <DeeplinkRoute>[]);
      expect((await d.redirectToStore(storeActions: [a])).succeeded, active);
    }
  });
}
