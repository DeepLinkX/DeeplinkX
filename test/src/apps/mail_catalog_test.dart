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
  test('Airmail opens separately from content', () async {
    final app = Airmail.open();
    expect(app.providerId, 'airmail');
    expect(app.website, Uri.parse('https://airmailapp.com/'));
    expect(app.androidPackageName, providerCatalog['airmail']!.androidPackage);
    expect(app.customScheme, providerCatalog['airmail']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['airmail']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(1));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '993160329');
    await checkOpen(app);
  });
  test('AppleMail opens separately from content', () async {
    final app = AppleMail.open();
    expect(app.providerId, 'apple_mail');
    expect(app.website, Uri.parse('https://www.icloud.com/mail/'));
    expect(app.androidPackageName, providerCatalog['apple_mail']!.androidPackage);
    expect(app.customScheme, providerCatalog['apple_mail']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['apple_mail']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(1));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '1108187098');
    await checkOpen(app);
  });
  test('Spark opens separately from content', () async {
    final app = Spark.open();
    expect(app.providerId, 'spark');
    expect(app.website, Uri.parse('https://sparkmailapp.com/'));
    expect(app.androidPackageName, providerCatalog['spark']!.androidPackage);
    expect(app.customScheme, providerCatalog['spark']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['spark']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '997102246');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.readdle.spark');
    await checkOpen(app);
  });
}
