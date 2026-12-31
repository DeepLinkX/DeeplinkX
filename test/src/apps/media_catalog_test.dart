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
  test('Aparat opens separately from content', () async {
    final app = Aparat.open();
    expect(app.providerId, 'aparat');
    expect(app.website, Uri.parse('https://www.aparat.com/'));
    expect(app.androidPackageName, providerCatalog['aparat']!.androidPackage);
    expect(app.customScheme, providerCatalog['aparat']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['aparat']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(0));

    await checkOpen(app);
  });
  test('Bilibili opens separately from content', () async {
    final app = Bilibili.open();
    expect(app.providerId, 'bilibili');
    expect(app.website, Uri.parse('https://www.bilibili.tv/'));
    expect(app.androidPackageName, providerCatalog['bilibili']!.androidPackage);
    expect(app.customScheme, providerCatalog['bilibili']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['bilibili']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(1));
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.bstar.intl');
    await checkOpen(app);
  });
  test('DisneyPlus opens separately from content', () async {
    final app = DisneyPlus.open();
    expect(app.providerId, 'disney_plus');
    expect(app.website, Uri.parse('https://www.disneyplus.com/'));
    expect(app.androidPackageName, providerCatalog['disney_plus']!.androidPackage);
    expect(app.customScheme, providerCatalog['disney_plus']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['disney_plus']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '1446075923');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.disney.disneyplus');
    await checkOpen(app);
  });
  test('Filimo opens separately from content', () async {
    final app = Filimo.open();
    expect(app.providerId, 'filimo');
    expect(app.website, Uri.parse('https://www.filimo.com/'));
    expect(app.androidPackageName, providerCatalog['filimo']!.androidPackage);
    expect(app.customScheme, providerCatalog['filimo']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['filimo']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(0));

    await checkOpen(app);
  });
}
