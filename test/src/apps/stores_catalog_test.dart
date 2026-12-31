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
  test('AltStoreClassic has a separate store opener', () async {
    final app = AltStoreClassic.open();
    expect(app.providerId, 'alt_store_classic');
    expect(app.platform, PlatformType.ios);
    expect(app.androidPackageName, providerCatalog['alt_store_classic']!.androidPackage);
    expect(app.customScheme, providerCatalog['alt_store_classic']!.customScheme);
    expect(app.macosBundleIdentifier, isNull);
    await checkOpen(app);
  });
  test('AltStorePal has a separate store opener', () async {
    final app = AltStorePal.open();
    expect(app.website, Uri.parse('https://altstore.io/'));
    expect(app.providerId, 'alt_store_pal');
    expect(app.platform, PlatformType.ios);
    expect(app.androidPackageName, providerCatalog['alt_store_pal']!.androidPackage);
    expect(app.customScheme, providerCatalog['alt_store_pal']!.customScheme);
    expect(app.macosBundleIdentifier, isNull);
    await checkOpen(app);
  });
}
