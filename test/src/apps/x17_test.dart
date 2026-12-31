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
  test('ride previews preserve both endpoints and reject the other provider', () {
    for (final host in ['app.snapp.taxi', 'app.tapsi.cab']) {
      final link = Uri.https(host, '/ride/abc123', {
        'origin': '35.70,51.40',
        'destination': '35.75,51.45',
        'token': 'one+two',
      });
      final snapp = host == 'app.snapp.taxi';
      final action = snapp ? SnappPassenger.openRidePreview(link: link) : TapsiPassenger.openRidePreview(link: link);
      expect(action.website, link);
      expect(action.nativeLinks.values, everyElement(link));
      expect(
        () => snapp ? TapsiPassenger.openRidePreview(link: link) : SnappPassenger.openRidePreview(link: link),
        throwsArgumentError,
      );
      for (final path in ['/ride/', '/ride/abc/confirm', '/ride/%2Fbooking', '/order/abc']) {
        final other = link.replace(path: path);
        expect(
          () => snapp ? SnappPassenger.openRidePreview(link: other) : TapsiPassenger.openRidePreview(link: other),
          throwsArgumentError,
        );
      }
    }
  });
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
  test('SnappPassenger rejects lookalikes and embedded credentials', () {
    for (final value in [
      'https://evil.example/x',
      'http://app.snapp.taxi/a',
      'https://user@app.snapp.taxi/a',
      'https://app.snapp.taxi:8443/a',
      'https://app.snapp.taxi/',
    ]) {
      expect(() => SnappPassenger.openRidePreview(link: Uri.parse(value)), throwsArgumentError);
    }
  });
  test('SnappPassenger.openRidePreview preserves the target and policy on every host', () async {
    final a = SnappPassenger.openRidePreview(link: Uri.parse('https://app.snapp.taxi/ride/example'));
    final web = Uri.parse('https://app.snapp.taxi/ride/example');
    expect(a.website, web);
    expect(a.providerId, isNotEmpty);
    expect(a.androidPackageName, 'cab.snapp.passenger');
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
        expect(target, 'cab.snapp.passenger');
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
  test('TapsiPassenger rejects lookalikes and embedded credentials', () {
    for (final value in [
      'https://evil.example/x',
      'http://app.tapsi.cab/a',
      'https://user@app.tapsi.cab/a',
      'https://app.tapsi.cab:8443/a',
      'https://app.tapsi.cab/',
    ]) {
      expect(() => TapsiPassenger.openRidePreview(link: Uri.parse(value)), throwsArgumentError);
    }
  });
  test('TapsiPassenger.openRidePreview preserves the target and policy on every host', () async {
    final a = TapsiPassenger.openRidePreview(link: Uri.parse('https://app.tapsi.cab/ride/example'));
    final web = Uri.parse('https://app.tapsi.cab/ride/example');
    expect(a.website, web);
    expect(a.providerId, isNotEmpty);
    expect(a.androidPackageName, 'taxi.tap30.passenger');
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
        expect(target, 'taxi.tap30.passenger');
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
