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
  test('Mastodon opens separately from content', () async {
    final app = Mastodon.open();
    expect(app.providerId, 'mastodon');
    expect(app.website, Uri.parse('https://joinmastodon.org/'));
    expect(app.androidPackageName, providerCatalog['mastodon']!.androidPackage);
    expect(app.customScheme, providerCatalog['mastodon']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['mastodon']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '1571998974');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'org.joinmastodon.android');
    await checkOpen(app);
  });
  test('Pixelfed opens separately from content', () async {
    final app = Pixelfed.open();
    expect(app.providerId, 'pixelfed');
    expect(app.website, Uri.parse('https://pixelfed.org/'));
    expect(app.androidPackageName, providerCatalog['pixelfed']!.androidPackage);
    expect(app.customScheme, providerCatalog['pixelfed']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['pixelfed']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(1));
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.pixelfed');
    await checkOpen(app);
  });
}
