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
  test('NavitimeJourney opens separately from content', () async {
    final app = NavitimeJourney.open();
    expect(app.providerId, 'navitime_journey');
    expect(app.website, Uri.parse('https://www.navitime.co.jp/'));
    expect(app.androidPackageName, providerCatalog['navitime_journey']!.androidPackage);
    expect(app.customScheme, providerCatalog['navitime_journey']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['navitime_journey']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '365876050');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.navitime.local.navitime');
    await checkOpen(app);
  });
  test('TransitJourney opens separately from content', () async {
    final app = TransitJourney.open();
    expect(app.providerId, 'transit_journey');
    expect(app.website, Uri.parse('https://transitapp.com/'));
    expect(app.androidPackageName, providerCatalog['transit_journey']!.androidPackage);
    expect(app.customScheme, providerCatalog['transit_journey']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['transit_journey']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '498151501');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.thetransitapp.droid');
    await checkOpen(app);
  });
}
