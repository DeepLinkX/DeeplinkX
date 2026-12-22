import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x/testing.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('system market dispatches once without a package or probe', () async {
    expect(() => AndroidMarket.openAppPage(packageName: '?'), throwsArgumentError);
    final action = AndroidMarket.openAppPage(packageName: 'a.b');
    expect(action.androidPackageName, isNull);
    expect(action.macosBundleIdentifier, isNull);
    expect(action.customScheme, 'market');
    expect(action.website.host, 'www.android.com');
    final seen = <AndroidIntentOption>[];
    final dl = DeeplinkX(
      launcherUtil: FakeLauncher(
        PlatformType.android,
        installed: (_) => fail('probe'),
        openIntent: (i) {
          seen.add(i);
          return false;
        },
      ),
    );
    expect(dl.previewStores([action]), [DeeplinkRoute.store]);
    expect(seen, isEmpty);
    expect((await dl.redirectToStore(storeActions: [action])).succeeded, isFalse);
    expect(seen.single.data, 'market://details?id=a.b');
    expect(seen.single.package, isNull);
    expect(dl.preview(action), [DeeplinkRoute.intent]);
    expect(DeeplinkX(platformType: PlatformType.ios).previewStores([action]), isEmpty);
  });
}
