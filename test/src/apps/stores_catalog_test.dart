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
  test('Aptoide has a separate store opener', () async {
    final app = Aptoide.open();
    expect(app.providerId, 'aptoide');
    expect(app.platform, PlatformType.android);
    expect(app.androidPackageName, providerCatalog['aptoide']!.androidPackage);
    expect(app.customScheme, providerCatalog['aptoide']!.customScheme);
    expect(app.macosBundleIdentifier, isNull);
    await checkOpen(app);
  });
  test('TencentMyApp has a separate store opener', () async {
    final app = TencentMyApp.open();
    expect(app.providerId, 'tencent_my_app');
    expect(app.platform, PlatformType.android);
    expect(app.androidPackageName, providerCatalog['tencent_my_app']!.androidPackage);
    expect(app.customScheme, providerCatalog['tencent_my_app']!.customScheme);
    expect(app.macosBundleIdentifier, isNull);
    await checkOpen(app);
  });
}
