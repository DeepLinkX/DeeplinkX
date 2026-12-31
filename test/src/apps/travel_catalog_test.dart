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
  test('AllTrails opens separately from content', () async {
    final app = AllTrails.open();
    expect(app.providerId, 'all_trails');
    expect(app.website, Uri.parse('https://www.alltrails.com/'));
    expect(app.androidPackageName, providerCatalog['all_trails']!.androidPackage);
    expect(app.customScheme, providerCatalog['all_trails']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['all_trails']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '405075943');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.alltrails.alltrails');
    await checkOpen(app);
  });
  test('GaiaGps opens separately from content', () async {
    final app = GaiaGps.open();
    expect(app.providerId, 'gaia_gps');
    expect(app.website, Uri.parse('https://www.gaiagps.com/'));
    expect(app.androidPackageName, providerCatalog['gaia_gps']!.androidPackage);
    expect(app.customScheme, providerCatalog['gaia_gps']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['gaia_gps']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '1201979492');
    expect(
      app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName,
      'com.trailbehind.android.gaiagps.pro',
    );
    await checkOpen(app);
  });
  test('Komoot opens separately from content', () async {
    final app = Komoot.open();
    expect(app.providerId, 'komoot');
    expect(app.website, Uri.parse('https://www.komoot.com/'));
    expect(app.androidPackageName, providerCatalog['komoot']!.androidPackage);
    expect(app.customScheme, providerCatalog['komoot']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['komoot']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '447374873');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'de.komoot.android');
    await checkOpen(app);
  });
  test('Strava opens separately from content', () async {
    final app = Strava.open();
    expect(app.providerId, 'strava');
    expect(app.website, Uri.parse('https://www.strava.com/'));
    expect(app.androidPackageName, providerCatalog['strava']!.androidPackage);
    expect(app.customScheme, providerCatalog['strava']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['strava']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '426826309');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.strava');
    await checkOpen(app);
  });
}
