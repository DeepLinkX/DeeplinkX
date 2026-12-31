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
  test('Medium opens separately from content', () async {
    final app = Medium.open();
    expect(app.providerId, 'medium');
    expect(app.website, Uri.parse('https://medium.com/'));
    expect(app.androidPackageName, providerCatalog['medium']!.androidPackage);
    expect(app.customScheme, providerCatalog['medium']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['medium']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '828256236');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.medium.reader');
    await checkOpen(app);
  });
  test('Tumblr opens separately from content', () async {
    final app = Tumblr.open();
    expect(app.providerId, 'tumblr');
    expect(app.website, Uri.parse('https://www.tumblr.com/'));
    expect(app.androidPackageName, providerCatalog['tumblr']!.androidPackage);
    expect(app.customScheme, providerCatalog['tumblr']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['tumblr']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '305343404');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.tumblr');
    await checkOpen(app);
  });
}
