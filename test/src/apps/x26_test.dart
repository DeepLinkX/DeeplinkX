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
  test('GoogleMeet rejects lookalikes and embedded credentials', () {
    for (final value in [
      'https://evil.example/x',
      'http://meet.google.com/a',
      'https://user@meet.google.com/a',
      'https://meet.google.com:8443/a',
      'https://meet.google.com/',
    ]) {
      expect(() => GoogleMeet.openLink(link: Uri.parse(value)), throwsArgumentError);
    }
  });
  test('GoogleMeet.openLink preserves the target and policy on every host', () async {
    final a = GoogleMeet.openLink(link: Uri.parse('https://meet.google.com/abc-defg-hij'));
    final web = Uri.parse('https://meet.google.com/abc-defg-hij');
    expect(a.website, web);
    expect(a.providerId, isNotEmpty);
    expect(a.androidPackageName, 'com.google.android.apps.tachyon');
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
        expect(target, 'com.google.android.apps.tachyon');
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
  test('Webex rejects lookalikes and embedded credentials', () {
    for (final value in [
      'https://evil.example/x',
      'http://webex.com/a',
      'https://user@webex.com/a',
      'https://webex.com:8443/a',
      'https://webex.com/',
    ]) {
      expect(() => Webex.openLink(link: Uri.parse(value)), throwsArgumentError);
    }
  });
  test('Webex.openLink preserves the target and policy on every host', () async {
    final a = Webex.openLink(link: Uri.parse('https://example.webex.com/meet/room'));
    final web = Uri.parse('https://example.webex.com/meet/room');
    expect(a.website, web);
    expect(a.providerId, isNotEmpty);
    expect(a.androidPackageName, 'com.cisco.webex.meetings');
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
        expect(target, 'com.cisco.webex.meetings');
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
  test('JitsiMeet rejects lookalikes and embedded credentials', () {
    for (final value in [
      'https://evil.example/x',
      'http://meet.jit.si/a',
      'https://user@meet.jit.si/a',
      'https://meet.jit.si:8443/a',
      'https://meet.jit.si/',
    ]) {
      expect(() => JitsiMeet.openLink(instance: Uri.https('meet.jit.si'), link: Uri.parse(value)), throwsArgumentError);
    }
  });
  test('JitsiMeet.openLink preserves the target and policy on every host', () async {
    final a = JitsiMeet.openLink(
      instance: Uri.https('meet.jit.si'),
      link: Uri.parse('https://meet.jit.si/ExampleRoom'),
    );
    final web = Uri.parse('https://meet.jit.si/ExampleRoom');
    expect(a.website, web);
    expect(a.providerId, isNotEmpty);
    expect(a.androidPackageName, 'org.jitsi.meet');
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
        expect(target, 'org.jitsi.meet');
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
