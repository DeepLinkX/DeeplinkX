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
  test('TruckerPath opens separately from content', () async {
    final app = TruckerPath.open();
    expect(app.providerId, 'trucker_path');
    expect(app.website, Uri.parse('https://truckerpath.com/'));
    expect(app.androidPackageName, providerCatalog['trucker_path']!.androidPackage);
    expect(app.customScheme, providerCatalog['trucker_path']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['trucker_path']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '782746890');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.sixdays.truckerpath');
    await checkOpen(app);
  });
}
