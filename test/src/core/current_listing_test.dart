import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x/src/utils/application_id_stub.dart' as browser;
import 'package:deeplink_x/src/utils/launcher_util.dart';
import 'package:deeplink_x/testing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:package_info_plus/package_info_plus.dart';

void main() {
  test('browser builds have no Android application ID', () async {
    expect(await browser.readApplicationId(), isNull);
  });

  test('reads the Android application ID for the installed build variant only', () async {
    PackageInfo.setMockInitialValues(
      appName: 'Demo',
      packageName: 'app.example.staging',
      version: '1.0.0',
      buildNumber: '1',
      buildSignature: '',
    );
    for (final host in PlatformType.values) {
      expect(
        await LauncherUtil(host).currentApplicationId(),
        host == PlatformType.android ? 'app.example.staging' : isNull,
      );
    }
    expect(await FakeLauncher(PlatformType.android).currentApplicationId(), isNull);
  });

  test('host ID is resolved once per operation, never during preview', () async {
    var queries = 0;
    final seen = <Uri>[];
    final a = PlayStore.openCurrentAppPage(referrer: 'campaign');
    final b = AndroidMarket.openCurrentAppPage();
    expect(a.androidPackageName, 'com.android.vending');
    expect((a as CatalogProvider).providerId, 'play_store');
    expect((b as CatalogProvider).providerId, 'android_market');
    expect(b.customScheme, 'market');
    expect(b.macosBundleIdentifier, isNull);
    expect(a.website.host, 'play.google.com');
    expect(a.supportedPlatforms, [PlatformType.android]);
    final dl = DeeplinkX(
      launcherUtil: FakeLauncher(
        PlatformType.android,
        applicationId: () async {
          queries++;
          return 'app.test.beta';
        },
        openNativeUrl: (url, _) {
          seen.add(url);
          return false;
        },
        openIntent: (i) {
          seen.add(Uri.parse(i.data!));
          return false;
        },
        openUrl: (u) {
          seen.add(u);
          return true;
        },
      ),
    );
    expect(dl.previewStores([a, b], fallback: DeeplinkFallback.storeThenWeb), [
      DeeplinkRoute.store,
      DeeplinkRoute.store,
      DeeplinkRoute.web,
    ]);
    expect(dl.webLink(a), isNull);
    expect(queries, 0);
    final result = await dl.redirectToStore(
      storeActions: [a, b],
      fallback: DeeplinkFallback.storeThenWeb,
    ) as DeeplinkLaunchSucceeded;
    expect(queries, 1);
    expect(result.selectedCandidate, same(a));
    expect(result.usedFallback, isTrue);
    expect(seen, hasLength(3));
    expect(seen.map((u) => u.queryParameters['id']), everyElement('app.test.beta'));
    expect(seen.last.queryParameters['referrer'], 'campaign');
    await dl.redirectToStore(storeActions: [b]);
    expect(queries, 2);
  });
  test('missing or throwing host permits an explicit listing', () async {
    final action = PlayStore.openCurrentAppPage();
    final dl = DeeplinkX(launcherUtil: FakeLauncher(PlatformType.android));
    expect(
      (await dl.redirectToStore(storeActions: [action]) as DeeplinkLaunchFailed).reason,
      DeeplinkFailureReason.noEligibleRoute,
    );
    final failing = DeeplinkX(
      launcherUtil: FakeLauncher(PlatformType.android, applicationId: () async => throw StateError('unavailable')),
    );
    expect(
      (await failing.redirectToStore(storeActions: [action]) as DeeplinkLaunchFailed).reason,
      DeeplinkFailureReason.platformError,
    );
    final explicit = PlayStore.openAppPage(packageName: 'org.example');
    expect(
      (await failing.redirectToStore(storeActions: [action, explicit]) as DeeplinkLaunchSucceeded).selectedCandidate,
      same(explicit),
    );
  });
  test('regional stores keep the host ID distinct from the AppGallery ID', () async {
    expect(() => HuaweiAppGalleryStore.openCurrentAppPage(appId: ''), throwsArgumentError);
    final stores = [
      CafeBazaarStore.openCurrentAppPage(referrer: 'promo'),
      MyketStore.openCurrentAppPage(),
      HuaweiAppGalleryStore.openCurrentAppPage(appId: 'C123', locale: 'en'),
    ];
    final urls = <Uri>[];
    final dl = DeeplinkX(
      launcherUtil: FakeLauncher(
        PlatformType.android,
        applicationId: () async => 'com.demo.beta',
        openIntent: (i) {
          urls.add(Uri.parse(i.data!));
          return false;
        },
        openUrl: (uri) {
          urls.add(uri);
          return uri.host == 'appgallery.huawei.com';
        },
      ),
    );
    final result = await dl.redirectToStore(
      storeActions: stores,
      fallback: DeeplinkFallback.storeThenWeb,
    ) as DeeplinkLaunchSucceeded;
    expect(result.selectedCandidate, same(stores.last));
    expect(urls.take(3).map((u) => u.queryParameters['id']), everyElement('com.demo.beta'));
    expect(urls.first.queryParameters['referrer'], 'promo');
    expect(urls.last.path, '/app/C123');
    expect(urls.last.queryParameters['locale'], 'en');
  });
}
