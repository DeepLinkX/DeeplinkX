import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x/testing.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('preserves the Play destination through fallback', () async {
    expect(() => PlayStore.openDeveloperPage(developerId: ''), throwsArgumentError);
    final action = PlayStore.openDeveloperPage(developerId: '5700313618786177705');
    final uri = action.universalLink;
    expect(uri.host, 'play.google.com');
    expect(uri.path, '/store/apps/dev');
    expect(uri.queryParameters['id'], '5700313618786177705');
    expect(action.fallbackLink, uri);
    final dl = DeeplinkX(
      launcherUtil: FakeLauncher(
        PlatformType.android,
        openNativeUrl: (url, package) {
          expect(package, 'com.android.vending');
          return false;
        },
        openUrl: (url) => url == uri,
      ),
    );
    expect(dl.webLink(action), uri);
    final result = await dl.launchAction(action) as DeeplinkLaunchSucceeded;
    expect(result.usedFallback, isTrue);
    expect(result.selectedCandidate, same(action));
  });
}
