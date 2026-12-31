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
  test('AmazonAppstore has a separate store opener', () async {
    final app = AmazonAppstore.open();
    expect(app.providerId, 'amazon_appstore');
    expect(app.platform, PlatformType.android);
    expect(app.androidPackageName, providerCatalog['amazon_appstore']!.androidPackage);
    expect(app.customScheme, providerCatalog['amazon_appstore']!.customScheme);
    expect(app.macosBundleIdentifier, isNull);
    await checkOpen(app);
  });
  test('GalaxyStore has a separate store opener', () async {
    final app = GalaxyStore.open();
    expect(app.providerId, 'galaxy_store');
    expect(app.platform, PlatformType.android);
    expect(app.androidPackageName, providerCatalog['galaxy_store']!.androidPackage);
    expect(app.customScheme, providerCatalog['galaxy_store']!.customScheme);
    expect(app.macosBundleIdentifier, isNull);
    await checkOpen(app);
  });
  test('RuStore has a separate store opener', () async {
    final app = RuStore.open();
    expect(app.providerId, 'ru_store');
    expect(app.platform, PlatformType.android);
    expect(app.androidPackageName, providerCatalog['ru_store']!.androidPackage);
    expect(app.customScheme, providerCatalog['ru_store']!.customScheme);
    expect(app.macosBundleIdentifier, isNull);
    await checkOpen(app);
  });
}
