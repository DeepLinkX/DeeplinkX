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
  test('Twitch opens separately from content', () async {
    final app = Twitch.open();
    expect(app.providerId, 'twitch');
    expect(app.website, Uri.parse('https://www.twitch.tv/'));
    expect(app.androidPackageName, providerCatalog['twitch']!.androidPackage);
    expect(app.customScheme, providerCatalog['twitch']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['twitch']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '460177396');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'tv.twitch.android.app');
    await checkOpen(app);
  });
  test('Vimeo opens separately from content', () async {
    final app = Vimeo.open();
    expect(app.providerId, 'vimeo');
    expect(app.website, Uri.parse('https://vimeo.com/'));
    expect(app.androidPackageName, providerCatalog['vimeo']!.androidPackage);
    expect(app.customScheme, providerCatalog['vimeo']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['vimeo']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '425194759');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.vimeo.android.videoapp');
    await checkOpen(app);
  });
}
