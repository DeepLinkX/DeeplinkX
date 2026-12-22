import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x/testing.dart';
import 'package:flutter_test/flutter_test.dart';

class _Mail extends CustomApp implements MailApp {
  _Mail(String package)
    : super(website: Uri.https(package), supportedPlatforms: const [PlatformType.android], androidPackageName: package);
}

void main() {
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
