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
  test('ApplePodcasts opens separately from content', () async {
    final app = ApplePodcasts.open();
    expect(app.macosBundleIdentifier, 'com.apple.podcasts');
    expect(app.providerId, 'apple_podcasts');
    expect(app.website, Uri.parse('https://podcasts.apple.com/'));
    expect(app.androidPackageName, providerCatalog['apple_podcasts']!.androidPackage);
    expect(app.customScheme, providerCatalog['apple_podcasts']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['apple_podcasts']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(1));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '525463029');
    await checkOpen(app);
  });
  test('PocketCasts opens separately from content', () async {
    final app = PocketCasts.open();
    expect(app.providerId, 'pocket_casts');
    expect(app.website, Uri.parse('https://pocketcasts.com/'));
    expect(app.androidPackageName, providerCatalog['pocket_casts']!.androidPackage);
    expect(app.customScheme, providerCatalog['pocket_casts']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['pocket_casts']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '414834813');
    expect(
      app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName,
      'au.com.shiftyjelly.pocketcasts',
    );
    await checkOpen(app);
  });
}
