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

  test('resolves opted-in store pages from a catalog identity', () {
    final target = ProviderHome('telegram', appleId: '686449807', playListing: true);
    expect(target.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'org.telegram.messenger');
    expect(target.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '686449807');
    expect(ProviderHome('telegram').storeActions, isEmpty);
  });
}
