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
  test('Flathub has a separate store opener', () async {
    final app = Flathub.open();
    expect(app.providerId, 'flathub');
    expect(app.platform, PlatformType.linux);
    expect(app.androidPackageName, providerCatalog['flathub']!.androidPackage);
    expect(app.customScheme, providerCatalog['flathub']!.customScheme);
    expect(app.macosBundleIdentifier, isNull);
    await checkOpen(app);
  });
  test('SnapStore has a separate store opener', () async {
    final app = SnapStore.open();
    expect(app.providerId, 'snap_store');
    expect(app.platform, PlatformType.linux);
    expect(app.androidPackageName, providerCatalog['snap_store']!.androidPackage);
    expect(app.customScheme, providerCatalog['snap_store']!.customScheme);
    expect(app.macosBundleIdentifier, isNull);
    await checkOpen(app);
  });
}
