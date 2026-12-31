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
  test('VK opens separately from content', () async {
    final app = VK.open();
    expect(app.providerId, 'vk');
    expect(app.website, Uri.parse('https://vk.com/'));
    expect(app.androidPackageName, providerCatalog['vk']!.androidPackage);
    expect(app.customScheme, providerCatalog['vk']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['vk']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(1));
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.vkontakte.android');
    await checkOpen(app);
  });
  test('Weibo opens separately from content', () async {
    final app = Weibo.open();
    expect(app.providerId, 'weibo');
    expect(app.website, Uri.parse('https://weibo.com/'));
    expect(app.androidPackageName, providerCatalog['weibo']!.androidPackage);
    expect(app.customScheme, providerCatalog['weibo']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['weibo']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '350962117');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.sina.weibo');
    await checkOpen(app);
  });
}
