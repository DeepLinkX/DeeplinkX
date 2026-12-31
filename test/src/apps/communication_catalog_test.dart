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
  test('IGap opens separately from content', () async {
    final app = IGap.open();
    expect(app.providerId, 'igap');
    expect(app.website, Uri.parse('https://igap.net/'));
    expect(app.androidPackageName, providerCatalog['igap']!.androidPackage);
    expect(app.customScheme, providerCatalog['igap']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['igap']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(0));

    await checkOpen(app);
  });
  test('SoroushPlus opens separately from content', () async {
    final app = SoroushPlus.open();
    expect(app.providerId, 'soroush_plus');
    expect(app.website, Uri.parse('https://splus.ir/'));
    expect(app.androidPackageName, providerCatalog['soroush_plus']!.androidPackage);
    expect(app.customScheme, providerCatalog['soroush_plus']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['soroush_plus']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(1));
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.splus.user');
    await checkOpen(app);
  });

  test('resolves opted-in store pages from a catalog identity', () {
    final target = ProviderHome('telegram', appleId: '686449807', playListing: true);
    expect(target.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'org.telegram.messenger');
    expect(target.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '686449807');
    expect(ProviderHome('telegram').storeActions, isEmpty);
  });
}
