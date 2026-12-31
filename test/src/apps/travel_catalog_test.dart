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
  test('SnappPassenger opens separately from content', () async {
    final app = SnappPassenger.open();
    expect(app.providerId, 'snapp_passenger');
    expect(app.website, Uri.parse('https://app.snapp.taxi/'));
    expect(app.androidPackageName, providerCatalog['snapp_passenger']!.androidPackage);
    expect(app.customScheme, providerCatalog['snapp_passenger']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['snapp_passenger']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(0));

    await checkOpen(app);
  });
  test('TapsiPassenger opens separately from content', () async {
    final app = TapsiPassenger.open();
    expect(app.providerId, 'tapsi_passenger');
    expect(app.website, Uri.parse('https://app.tapsi.cab/'));
    expect(app.androidPackageName, providerCatalog['tapsi_passenger']!.androidPackage);
    expect(app.customScheme, providerCatalog['tapsi_passenger']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['tapsi_passenger']!.macosBundleIdentifier);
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
