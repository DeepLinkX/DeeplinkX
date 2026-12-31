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
  test('EpicGamesStore has a separate store opener', () async {
    final app = EpicGamesStore.open();
    expect(app.providerId, 'epic_games_store');
    expect(app.platform, PlatformType.ios);
    expect(app.androidPackageName, providerCatalog['epic_games_store']!.androidPackage);
    expect(app.customScheme, providerCatalog['epic_games_store']!.customScheme);
    expect(app.macosBundleIdentifier, isNull);
    await checkOpen(app);
  });
  test('Steam has a separate store opener', () async {
    final app = Steam.open();
    expect(app.providerId, 'steam');
    expect(app.platform, PlatformType.windows);
    expect(app.androidPackageName, providerCatalog['steam']!.androidPackage);
    expect(app.customScheme, providerCatalog['steam']!.customScheme);
    expect(app.macosBundleIdentifier, isNull);
    await checkOpen(app);
  });
}
