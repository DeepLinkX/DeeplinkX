import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x/testing.dart';
import 'package:flutter_test/flutter_test.dart';

class _Broken extends PlayStoreOpenAppPageAction {
  _Broken() : super(packageName: 'app.test');
  @override
  Uri get fallbackLink => throw StateError('unavailable');
}

void main() {
  test('explicit store web pass preserves order, identity and policy', () async {
    final first = PlayStore.openAppPage(packageName: 'a.one');
    final second = PlayStore.openAppPage(packageName: 'b.two');
    final stores = [first, IOSAppStore.openAppPage(appId: '1', appName: 'a'), second];
    for (final policy in DeeplinkFallback.values) {
      final web = policy == DeeplinkFallback.webOnly || policy == DeeplinkFallback.storeThenWeb;
      for (var stop = 1; stop <= 5; stop++) {
        final calls = <String>[];
        bool accept(String route, Uri url) {
          calls.add('$route:${url.queryParameters['id']}');
          return calls.length == stop;
        }

        final dl = DeeplinkX(
          launcherUtil: FakeLauncher(
            PlatformType.android,
            openNativeUrl: (url, _) => accept('native', url),
            openUrl: (url) => accept('web', url),
          ),
        );
        expect(dl.previewStores(stores, fallback: policy), [
          DeeplinkRoute.store,
          DeeplinkRoute.store,
          if (web) ...[DeeplinkRoute.web, DeeplinkRoute.web],
        ]);
        expect(calls, isEmpty);
        final result = await dl.redirectToStore(storeActions: stores, fallback: policy);
        expect(
          calls,
          [
            'native:a.one',
            'native:b.two',
            if (web) ...['web:a.one', 'web:b.two'],
          ].take(stop),
        );
        expect(result.succeeded, stop <= calls.length);
        if (result is DeeplinkLaunchSucceeded) {
          expect(result.usedFallback, stop > 2);
          expect(result.selectedCandidate, same(stop.isOdd ? first : second));
        }
      }
    }
  });
  test('a broken fallback does not hide a later route', () async {
    final dl = DeeplinkX(launcherUtil: FakeLauncher(PlatformType.android, installed: (_) => false));
    final result = await dl.redirectToStore(
      storeActions: [
        _Broken(),
        PlayStore.openAppPage(packageName: 'app.test'),
      ],
      fallback: DeeplinkFallback.webOnly,
    );
    expect(result.succeeded, isTrue);
  });
}
