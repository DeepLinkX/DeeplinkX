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
  test('Evolution opens separately from content', () async {
    final app = Evolution.open();
    expect(app.providerId, 'evolution');
    expect(app.website, Uri.parse('https://wiki.gnome.org/Apps/Evolution'));
    expect(app.androidPackageName, providerCatalog['evolution']!.androidPackage);
    expect(app.customScheme, providerCatalog['evolution']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['evolution']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(0));

    await checkOpen(app);
  });
  test('Geary opens separately from content', () async {
    final app = Geary.open();
    expect(app.providerId, 'geary');
    expect(app.website, Uri.parse('https://wiki.gnome.org/Apps/Geary'));
    expect(app.androidPackageName, providerCatalog['geary']!.androidPackage);
    expect(app.customScheme, providerCatalog['geary']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['geary']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(0));

    await checkOpen(app);
  });
  test('KMail opens separately from content', () async {
    final app = KMail.open();
    expect(app.providerId, 'kmail');
    expect(app.website, Uri.parse('https://apps.kde.org/kmail2/'));
    expect(app.androidPackageName, providerCatalog['kmail']!.androidPackage);
    expect(app.customScheme, providerCatalog['kmail']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['kmail']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(0));

    await checkOpen(app);
  });
}
