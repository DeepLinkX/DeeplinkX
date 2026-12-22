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
  test('Digikala rejects lookalikes and embedded credentials', () {
    for (final value in [
      'https://evil.example/x',
      'http://www.digikala.com/a',
      'https://user@www.digikala.com/a',
      'https://www.digikala.com:8443/a',
      'https://www.digikala.com/',
    ]) {
      expect(() => Digikala.openLink(link: Uri.parse(value)), throwsArgumentError);
    }
  });
  test('Digikala.openLink preserves the target and policy on every host', () async {
    final a = Digikala.openLink(link: Uri.parse('https://www.digikala.com/product/dkp-123/'));
    final web = Uri.parse('https://www.digikala.com/product/dkp-123/');
    expect(a.website, web);
    expect(a.providerId, isNotEmpty);
    expect(a.androidPackageName, 'com.digikala');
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
        expect(target, 'com.digikala');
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
  test('Torob rejects lookalikes and embedded credentials', () {
    for (final value in [
      'https://evil.example/x',
      'http://torob.com/a',
      'https://user@torob.com/a',
      'https://torob.com:8443/a',
      'https://torob.com/',
    ]) {
      expect(() => Torob.openLink(link: Uri.parse(value)), throwsArgumentError);
    }
  });
  test('Torob.openLink preserves the target and policy on every host', () async {
    final a = Torob.openLink(link: Uri.parse('https://torob.com/p/example/'));
    final web = Uri.parse('https://torob.com/p/example/');
    expect(a.website, web);
    expect(a.providerId, isNotEmpty);
    expect(a.androidPackageName, 'ir.torob');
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
        expect(target, 'ir.torob');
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
