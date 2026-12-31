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
  test('Behance opens separately from content', () async {
    final app = Behance.open();
    expect(app.providerId, 'behance');
    expect(app.website, Uri.parse('https://www.behance.net/'));
    expect(app.androidPackageName, providerCatalog['behance']!.androidPackage);
    expect(app.customScheme, providerCatalog['behance']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['behance']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '489667151');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.behance.behance');
    await checkOpen(app);
  });
  test('Patreon opens separately from content', () async {
    final app = Patreon.open();
    expect(app.providerId, 'patreon');
    expect(app.website, Uri.parse('https://www.patreon.com/'));
    expect(app.androidPackageName, providerCatalog['patreon']!.androidPackage);
    expect(app.customScheme, providerCatalog['patreon']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['patreon']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '1044456188');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.patreon.android');
    await checkOpen(app);
  });
}
