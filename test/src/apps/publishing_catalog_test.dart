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
  test('Lemon8 opens separately from content', () async {
    final app = Lemon8.open();
    expect(app.providerId, 'lemon8');
    expect(app.website, Uri.parse('https://www.lemon8-app.com/'));
    expect(app.androidPackageName, providerCatalog['lemon8']!.androidPackage);
    expect(app.customScheme, providerCatalog['lemon8']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['lemon8']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '1498607143');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.bd.nproject');
    await checkOpen(app);
  });
  test('RedNote opens separately from content', () async {
    final app = RedNote.open();
    expect(app.providerId, 'red_note');
    expect(app.website, Uri.parse('https://www.xiaohongshu.com/'));
    expect(app.androidPackageName, providerCatalog['red_note']!.androidPackage);
    expect(app.customScheme, providerCatalog['red_note']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['red_note']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '741292507');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.xingin.xhs');
    await checkOpen(app);
  });
}
