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
  test('TelegramDestination rejects lookalikes and embedded credentials', () {
    for (final value in [
      'https://evil.example/x',
      'http://t.me/a',
      'https://user@t.me/a',
      'https://t.me:8443/a',
      'https://t.me/',
    ]) {
      expect(() => TelegramDestination.openLink(link: Uri.parse(value)), throwsArgumentError);
    }
  });

  test('Telegram native links preserve IDs and private token', () {
    final a = TelegramDestination.invitation(token: 'demo_token');
    expect(a.nativeLinks[PlatformType.linux]!.queryParameters['invite'], 'demo_token');
    expect(
      TelegramDestination.message(
        username: 'example',
        messageId: 5,
      ).nativeLinks[PlatformType.windows]!.queryParameters['post'],
      '5',
    );
    expect(() => TelegramDestination.message(username: 'name', messageId: 0), throwsArgumentError);
  });
  test('TelegramDestination.openLink preserves the target and policy on every host', () async {
    final a = TelegramDestination.openLink(link: Uri.parse('https://t.me/telegram/123'));
    final web = Uri.parse('https://t.me/telegram/123');
    expect(a.website, web);
    expect(a.providerId, isNotEmpty);
    expect(a.androidPackageName, 'org.telegram.messenger');
    expect(
      a.supportedPlatforms,
      unorderedEquals(<PlatformType>[
        PlatformType.android,
        PlatformType.ios,
        PlatformType.windows,
        PlatformType.macos,
        PlatformType.linux,
      ]),
    );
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
        expect(target, 'org.telegram.messenger');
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
