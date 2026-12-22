import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x/testing.dart';
import 'package:flutter_test/flutter_test.dart';

class _Mail extends CustomApp implements MailApp {
  _Mail(String package, [List<PlatformType> platforms = const [PlatformType.android]])
    : super(website: Uri.https(package), supportedPlatforms: platforms, androidPackageName: package);
}

void main() {
  for (final host in PlatformType.values) {
    test('filters available mail clients and tries native routes on $host', () async {
      const mobile = [PlatformType.android, PlatformType.ios];
      const outlookHosts = [...mobile, PlatformType.macos, PlatformType.windows];
      const protonHosts = [...outlookHosts, PlatformType.linux];
      final gmail = _Mail('gmail.example', mobile);
      final outlook = _Mail('outlook.example', outlookHosts);
      final proton = _Mail('proton.example', protonHosts);
      final candidates = [gmail, outlook, proton];
      final calls = <App>[];
      final client = DeeplinkX(
        launcherUtil: FakeLauncher(
          host,
          installed: (app) => app != gmail,
          openApp: (app) {
            calls.add(app);
            return app == proton;
          },
          openUrl: (_) => fail('No implicit browser or default mail route'),
        ),
      );
      final visible = await client.filterInstalledApps(candidates);
      expect(visible, [if (outlookHosts.contains(host)) outlook, if (protonHosts.contains(host)) proton]);
      final result = await client.launchMailApp(visible);
      expect(result.succeeded, host != PlatformType.web);
      expect(calls, visible);
    });
  }

  test('opens the first available candidate and honors explicit fallback', () async {
    final a = _Mail('a.example');
    final b = _Mail('b.example');
    final calls = <App>[];
    final dl = DeeplinkX(
      launcherUtil: FakeLauncher(
        PlatformType.android,
        openApp: (app) {
          calls.add(app);
          return identical(app, b);
        },
      ),
    );
    expect((await dl.launchMailApp([])).succeeded, isFalse);
    expect((await dl.launchMailApp([a, b, a]) as DeeplinkLaunchSucceeded).selectedCandidate, same(b));
    expect(calls, [a, b]);
    expect((await dl.launchMailApp([a])).succeeded, isFalse);
    expect(
      (await dl.launchMailApp([a], fallback: DeeplinkFallback.webOnly) as DeeplinkLaunchSucceeded).usedFallback,
      isTrue,
    );
  });
}
