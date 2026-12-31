import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x/testing.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> checkOpen(App app) async {
  final entry = providerCatalog[(app as CatalogProvider).providerId]!;
  expect(entry.platforms, unorderedEquals(app.supportedPlatforms.map((p) => p.name)));
  for (final host in PlatformType.values) {
    final failed = DeeplinkX(
      launcherUtil: FakeLauncher(
        host,
        installed: (_) => false,
        openApp: (_) => false,
        openNativeUrl: (_, _) => false,
        openUrl: (_) => false,
      ),
    );
    expect((await failed.launchApp(app, fallback: DeeplinkFallback.none)).succeeded, isFalse);
    final dl = DeeplinkX(launcherUtil: FakeLauncher(host));
    expect(
      (await dl.launchApp(app, fallback: DeeplinkFallback.none)).succeeded,
      app.supportedPlatforms.contains(host),
      reason: '${entry.name} $host',
    );
    expect(dl.webLink(app), Uri.parse(entry.website));
    expect((await dl.launchApp(app)).succeeded, isTrue);
  }
}

void main() {
  test('AmazonShopping opens separately from content', () async {
    final app = AmazonShopping.open();
    expect(app.providerId, 'amazon_shopping');
    expect(app.website, Uri.parse('https://www.amazon.com/'));
    expect(app.androidPackageName, providerCatalog['amazon_shopping']!.androidPackage);
    expect(app.customScheme, providerCatalog['amazon_shopping']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['amazon_shopping']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '297606951');
    expect(
      app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName,
      'com.amazon.mShop.android.shopping',
    );
    await checkOpen(app);
  });
  test('Digikala opens separately from content', () async {
    final app = Digikala.open();
    expect(app.providerId, 'digikala');
    expect(app.website, Uri.parse('https://www.digikala.com/'));
    expect(app.androidPackageName, providerCatalog['digikala']!.androidPackage);
    expect(app.customScheme, providerCatalog['digikala']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['digikala']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(0));

    await checkOpen(app);
  });
  test('EBay opens separately from content', () async {
    final app = EBay.open();
    expect(app.providerId, 'ebay');
    expect(app.website, Uri.parse('https://www.ebay.com/'));
    expect(app.androidPackageName, providerCatalog['ebay']!.androidPackage);
    expect(app.customScheme, providerCatalog['ebay']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['ebay']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '282614216');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.ebay.mobile');
    await checkOpen(app);
  });
  test('Etsy opens separately from content', () async {
    final app = Etsy.open();
    expect(app.providerId, 'etsy');
    expect(app.website, Uri.parse('https://www.etsy.com/'));
    expect(app.androidPackageName, providerCatalog['etsy']!.androidPackage);
    expect(app.customScheme, providerCatalog['etsy']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['etsy']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '477128284');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.etsy.android');
    await checkOpen(app);
  });
  test('Shop opens separately from content', () async {
    final app = Shop.open();
    expect(app.providerId, 'shop');
    expect(app.website, Uri.parse('https://shop.app/'));
    expect(app.androidPackageName, providerCatalog['shop']!.androidPackage);
    expect(app.customScheme, providerCatalog['shop']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['shop']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '1223471316');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.shopify.arrive');
    await checkOpen(app);
  });
  test('Torob opens separately from content', () async {
    final app = Torob.open();
    expect(app.providerId, 'torob');
    expect(app.website, Uri.parse('https://torob.com/'));
    expect(app.androidPackageName, providerCatalog['torob']!.androidPackage);
    expect(app.customScheme, providerCatalog['torob']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['torob']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(0));

    await checkOpen(app);
  });
}
