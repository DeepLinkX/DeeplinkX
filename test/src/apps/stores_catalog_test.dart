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
  test('OppoAppMarket has a separate store opener', () async {
    final app = OppoAppMarket.open();
    expect(app.providerId, 'oppo_app_market');
    expect(app.platform, PlatformType.android);
    expect(app.androidPackageName, providerCatalog['oppo_app_market']!.androidPackage);
    expect(app.customScheme, providerCatalog['oppo_app_market']!.customScheme);
    expect(app.macosBundleIdentifier, isNull);
    await checkOpen(app);
  });
  test('VivoAppStore has a separate store opener', () async {
    final app = VivoAppStore.open();
    expect(app.providerId, 'vivo_app_store');
    expect(app.platform, PlatformType.android);
    expect(app.androidPackageName, providerCatalog['vivo_app_store']!.androidPackage);
    expect(app.customScheme, providerCatalog['vivo_app_store']!.customScheme);
    expect(app.macosBundleIdentifier, isNull);
    await checkOpen(app);
  });
  test('XiaomiGetApps has a separate store opener', () async {
    final app = XiaomiGetApps.open();
    expect(app.providerId, 'xiaomi_get_apps');
    expect(app.platform, PlatformType.android);
    expect(app.androidPackageName, providerCatalog['xiaomi_get_apps']!.androidPackage);
    expect(app.customScheme, providerCatalog['xiaomi_get_apps']!.customScheme);
    expect(app.macosBundleIdentifier, isNull);
    await checkOpen(app);
  });
}
