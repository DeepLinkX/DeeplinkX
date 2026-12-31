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
  test('Discord opens separately from content', () async {
    final app = Discord.open();
    expect(app.macosBundleIdentifier, 'com.hnc.Discord');
    expect(app.providerId, 'discord');
    expect(app.website, Uri.parse('https://discord.com/app/'));
    expect(app.androidPackageName, providerCatalog['discord']!.androidPackage);
    expect(app.customScheme, providerCatalog['discord']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['discord']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '985746746');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.discord');
    await checkOpen(app);
  });
  test('MatrixRoom opens separately from content', () async {
    final app = MatrixRoom.open();
    expect(app.providerId, 'matrix_room');
    expect(app.website, Uri.parse('https://app.element.io/'));
    expect(app.androidPackageName, providerCatalog['matrix_room']!.androidPackage);
    expect(app.customScheme, providerCatalog['matrix_room']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['matrix_room']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '1631335820');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'io.element.android.x');
    await checkOpen(app);
  });
}
