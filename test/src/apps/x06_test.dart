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
  test('rejects invalid XiaomiGetApps input', () {
    expect(() => XiaomiGetApps.openAppPage(packageName: 'a/b'), throwsArgumentError);
  });
  test('XiaomiGetApps.openAppPage preserves the target and policy on every host', () async {
    final a = XiaomiGetApps.openAppPage(packageName: 'org.telegram.messenger');
    final web = Uri.parse('market://details?id=org.telegram.messenger');
    expect(a.website, web);
    expect(a.providerId, isNotEmpty);
    expect(a.androidPackageName, 'com.xiaomi.mipicks');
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
      expect(d.webLink(a), isNull);
      expect(d.preview(a, fallback: DeeplinkFallback.none), hasLength(native == null ? 0 : 1));
      expect(opened, isEmpty);
      expect((await d.launchAction(a, fallback: DeeplinkFallback.none)).succeeded, isFalse);
      expect(opened, [?native]);
      if (p == PlatformType.android && native != null) {
        expect(target, 'com.xiaomi.mipicks');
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
  test('XiaomiGetApps store redirection respects host', () async {
    final a = XiaomiGetApps.openAppPage(packageName: 'org.telegram.messenger');
    for (final p in PlatformType.values) {
      final d = DeeplinkX(launcherUtil: FakeLauncher(p));
      final active = p == a.platform && a.nativeLinks.containsKey(p);
      expect(d.previewStores([a]), active ? [DeeplinkRoute.store] : <DeeplinkRoute>[]);
      expect((await d.redirectToStore(storeActions: [a])).succeeded, active);
    }
  });
  test('rejects invalid OppoAppMarket input', () {
    expect(() => OppoAppMarket.openAppPage(packageName: 'a/b'), throwsArgumentError);
  });
  test('OppoAppMarket.openAppPage preserves the target and policy on every host', () async {
    final a = OppoAppMarket.openAppPage(packageName: 'org.telegram.messenger');
    final web = Uri.parse('market://details?id=org.telegram.messenger');
    expect(a.website, web);
    expect(a.providerId, isNotEmpty);
    expect(a.androidPackageName, 'com.heytap.market');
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
      expect(d.webLink(a), isNull);
      expect(d.preview(a, fallback: DeeplinkFallback.none), hasLength(native == null ? 0 : 1));
      expect(opened, isEmpty);
      expect((await d.launchAction(a, fallback: DeeplinkFallback.none)).succeeded, isFalse);
      expect(opened, [?native]);
      if (p == PlatformType.android && native != null) {
        expect(target, 'com.heytap.market');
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
  test('OppoAppMarket store redirection respects host', () async {
    final a = OppoAppMarket.openAppPage(packageName: 'org.telegram.messenger');
    for (final p in PlatformType.values) {
      final d = DeeplinkX(launcherUtil: FakeLauncher(p));
      final active = p == a.platform && a.nativeLinks.containsKey(p);
      expect(d.previewStores([a]), active ? [DeeplinkRoute.store] : <DeeplinkRoute>[]);
      expect((await d.redirectToStore(storeActions: [a])).succeeded, active);
    }
  });
  test('rejects invalid VivoAppStore input', () {
    expect(() => VivoAppStore.openAppPage(packageName: 'a/b'), throwsArgumentError);
  });
  test('VivoAppStore.openAppPage preserves the target and policy on every host', () async {
    final a = VivoAppStore.openAppPage(packageName: 'org.telegram.messenger');
    final web = Uri.parse('market://details?id=org.telegram.messenger');
    expect(a.website, web);
    expect(a.providerId, isNotEmpty);
    expect(a.androidPackageName, 'com.bbk.appstore');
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
      expect(d.webLink(a), isNull);
      expect(d.preview(a, fallback: DeeplinkFallback.none), hasLength(native == null ? 0 : 1));
      expect(opened, isEmpty);
      expect((await d.launchAction(a, fallback: DeeplinkFallback.none)).succeeded, isFalse);
      expect(opened, [?native]);
      if (p == PlatformType.android && native != null) {
        expect(target, 'com.bbk.appstore');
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
  test('VivoAppStore store redirection respects host', () async {
    final a = VivoAppStore.openAppPage(packageName: 'org.telegram.messenger');
    for (final p in PlatformType.values) {
      final d = DeeplinkX(launcherUtil: FakeLauncher(p));
      final active = p == a.platform && a.nativeLinks.containsKey(p);
      expect(d.previewStores([a]), active ? [DeeplinkRoute.store] : <DeeplinkRoute>[]);
      expect((await d.redirectToStore(storeActions: [a])).succeeded, active);
    }
  });
}
