import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x/src/utils/application_id_stub.dart' as browser;
import 'package:deeplink_x/testing.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:package_info_plus/package_info_plus.dart';

void main() {
  setUp(() {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
  });

  void setPackage(String id) => PackageInfo.setMockInitialValues(
    appName: 'Demo',
    packageName: id,
    version: '1.0.0',
    buildNumber: '1',
    buildSignature: '',
  );

  test('browser builds have no Android application ID', () async {
    expect(await browser.readApplicationId(), isNull);
  });

  test('rejects non-Android platforms even with valid metadata', () async {
    setPackage('app.example');
    for (final platform in TargetPlatform.values.where((p) => p != TargetPlatform.android)) {
      debugDefaultTargetPlatformOverride = platform;
      await expectLater(CurrentAppPage.packageName(), throwsUnsupportedError);
    }
  });

  test('invalid metadata fails before routing and leaves explicit listings usable', () async {
    for (final invalid in ['', '   ', 'app', 'app..id', 'app.2example', 'app.id?foo']) {
      setPackage(invalid);
      await expectLater(CurrentAppPage.packageName(), throwsStateError);
      expect(() => AndroidMarket.openAppPage(packageName: invalid), throwsArgumentError);
    }
    final launcher = DeeplinkX(launcherUtil: FakeLauncher(PlatformType.android));
    final result = await launcher.redirectToStore(storeActions: [PlayStore.openAppPage(packageName: 'app.other')]);
    expect(result.succeeded, isTrue);
  });

  test('all five stores share a variant ID and retain their own parameters and routes', () async {
    setPackage('app.example.staging_2.debug');
    final id = await CurrentAppPage.packageName();
    expect(id, 'app.example.staging_2.debug');
    const referrer = 'utm_source=store & beta+1';
    final play = PlayStore.openAppPage(packageName: id, referrer: referrer, language: 'fa');
    final bazaar = CafeBazaarStore.openAppPage(packageName: id, referrer: referrer);
    final myket = MyketStore.openAppPage(packageName: id, referrer: referrer);
    final huawei = HuaweiAppGalleryStore.openAppPage(
      packageName: id,
      appId: 'C123',
      referrer: referrer,
      locale: 'fa_IR',
    );
    final market = AndroidMarket.openAppPage(packageName: id);
    final stores = <StoreOpenAppPageAction>[play, bazaar, myket, huawei, market];
    expect(play.universalLink.queryParameters['hl'], 'fa');
    expect(bazaar.androidIntentOptions.package, bazaar.androidPackageName);
    expect(huawei.appLink.queryParameters['locale'], 'fa_IR');
    expect(huawei.fallbackLink.path, '/app/C123');
    expect(huawei.fallbackLink.queryParameters['locale'], 'fa_IR');
    expect(market.intent.package, isNull);
    expect(market.intent.data, 'market://details?id=$id');
    final calls = <Uri>[];
    bool record(Uri uri) {
      calls.add(uri);
      return calls.length == 9;
    }

    final dl = DeeplinkX(
      launcherUtil: FakeLauncher(
        PlatformType.android,
        openNativeUrl: (uri, _) => record(uri),
        openUrl: record,
        openIntent: (intent) => record(Uri.parse(intent.data!)),
      ),
    );
    const fallback = DeeplinkFallback.storeThenWeb;
    expect(dl.previewStores(stores), List.filled(5, DeeplinkRoute.store));
    expect(dl.previewStores(stores, fallback: fallback), [
      ...List.filled(5, DeeplinkRoute.store),
      ...List.filled(4, DeeplinkRoute.web),
    ]);
    expect(calls, isEmpty);
    final result = await dl.redirectToStore(storeActions: stores, fallback: fallback);
    expect(calls.take(5).map((uri) => uri.queryParameters['id']), everyElement(id));
    expect(calls.skip(5), [play.fallbackLink, bazaar.fallbackLink, myket.fallbackLink, huawei.fallbackLink]);
    expect(
      calls.where((uri) => uri.scheme != 'market').map((uri) => uri.queryParameters['referrer']),
      everyElement(referrer),
    );
    expect((result as DeeplinkLaunchSucceeded).selectedCandidate, same(huawei));
    expect(result.usedFallback, isTrue);
  });
}
