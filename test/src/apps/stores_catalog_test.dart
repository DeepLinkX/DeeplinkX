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
  test('FDroid has a separate store opener', () async {
    final app = FDroid.open();
    expect(app.providerId, 'fdroid');
    expect(app.platform, PlatformType.android);
    expect(app.androidPackageName, providerCatalog['fdroid']!.androidPackage);
    expect(app.customScheme, providerCatalog['fdroid']!.customScheme);
    expect(app.macosBundleIdentifier, isNull);
    await checkOpen(app);
  });
  test('IndusAppstore has a separate store opener', () async {
    final app = IndusAppstore.open();
    expect(app.providerId, 'indus_appstore');
    expect(app.platform, PlatformType.android);
    expect(app.androidPackageName, providerCatalog['indus_appstore']!.androidPackage);
    expect(app.customScheme, providerCatalog['indus_appstore']!.customScheme);
    expect(app.macosBundleIdentifier, isNull);
    await checkOpen(app);
  });
  test('OneStore has a separate store opener', () async {
    final app = OneStore.open();
    expect(app.providerId, 'one_store');
    expect(app.platform, PlatformType.android);
    expect(app.androidPackageName, providerCatalog['one_store']!.androidPackage);
    expect(app.customScheme, providerCatalog['one_store']!.customScheme);
    expect(app.macosBundleIdentifier, isNull);
    await checkOpen(app);
  });
}
