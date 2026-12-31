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
  test('Anardoni has a separate store opener', () async {
    final app = Anardoni.open();
    expect(app.providerId, 'anardoni');
    expect(app.platform, PlatformType.ios);
    expect(app.androidPackageName, providerCatalog['anardoni']!.androidPackage);
    expect(app.customScheme, providerCatalog['anardoni']!.customScheme);
    expect(app.macosBundleIdentifier, isNull);
    await checkOpen(app);
  });
  test('SibApp has a separate store opener', () async {
    final app = SibApp.open();
    expect(app.providerId, 'sib_app');
    expect(app.platform, PlatformType.ios);
    expect(app.androidPackageName, providerCatalog['sib_app']!.androidPackage);
    expect(app.customScheme, providerCatalog['sib_app']!.customScheme);
    expect(app.macosBundleIdentifier, isNull);
    await checkOpen(app);
  });
  test('Sibche has a separate store opener', () async {
    final app = Sibche.open();
    expect(app.providerId, 'sibche');
    expect(app.platform, PlatformType.ios);
    expect(app.androidPackageName, providerCatalog['sibche']!.androidPackage);
    expect(app.customScheme, providerCatalog['sibche']!.customScheme);
    expect(app.macosBundleIdentifier, isNull);
    await checkOpen(app);
  });
}
