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
  test('rejects invalid FDroid input', () {
    expect(() => FDroid.openAppPage(packageName: 'a/b'), throwsArgumentError);
  });
  test('FDroid.openAppPage preserves the target and policy on every host', () async {
    final a = FDroid.openAppPage(packageName: 'net.osmand.plus');
    final web = Uri.parse('https://f-droid.org/packages/net.osmand.plus');
    expect(a.website, web);
    expect(a.providerId, isNotEmpty);
    expect(a.androidPackageName, 'org.fdroid.fdroid');
    expect(a.supportedPlatforms, unorderedEquals(<PlatformType>[PlatformType.android]));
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
        expect(target, 'org.fdroid.fdroid');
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
  test('FDroid store redirection respects host', () async {
    final a = FDroid.openAppPage(packageName: 'net.osmand.plus');
    for (final p in PlatformType.values) {
      final d = DeeplinkX(launcherUtil: FakeLauncher(p));
      final active = p == a.platform && a.nativeLinks.containsKey(p);
      expect(d.previewStores([a]), active ? [DeeplinkRoute.store] : <DeeplinkRoute>[]);
      expect((await d.redirectToStore(storeActions: [a])).succeeded, active);
    }
  });
  test('IndusAppstore rejects lookalikes and embedded credentials', () {
    for (final value in [
      'https://evil.example/x',
      'http://www.indusappstore.com/a',
      'https://user@www.indusappstore.com/a',
      'https://www.indusappstore.com:8443/a',
      'https://www.indusappstore.com/',
    ]) {
      expect(() => IndusAppstore.openLink(link: Uri.parse(value)), throwsArgumentError);
    }
  });
  test('IndusAppstore.openLink preserves the target and policy on every host', () async {
    final a = IndusAppstore.openLink(
      link: Uri.parse(
        'https://www.indusappstore.com/apps/communication/telegram/org.telegram.messenger/?id=org.telegram.messenger&page=details',
      ),
    );
    final web = Uri.parse(
      'https://www.indusappstore.com/apps/communication/telegram/org.telegram.messenger/?id=org.telegram.messenger&page=details',
    );
    expect(a.website, web);
    expect(a.providerId, isNotEmpty);
    expect(a.androidPackageName, 'com.indus.appstore');
    expect(a.supportedPlatforms, unorderedEquals(<PlatformType>[PlatformType.android]));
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
        expect(target, 'com.indus.appstore');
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
  test('IndusAppstore store redirection respects host', () async {
    final a = IndusAppstore.openLink(
      link: Uri.parse(
        'https://www.indusappstore.com/apps/communication/telegram/org.telegram.messenger/?id=org.telegram.messenger&page=details',
      ),
    );
    for (final p in PlatformType.values) {
      final d = DeeplinkX(launcherUtil: FakeLauncher(p));
      final active = p == a.platform && a.nativeLinks.containsKey(p);
      expect(d.previewStores([a]), active ? [DeeplinkRoute.store] : <DeeplinkRoute>[]);
      expect((await d.redirectToStore(storeActions: [a])).succeeded, active);
    }
  });
}
