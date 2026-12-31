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
  test('AquaMail opens separately from content', () async {
    final app = AquaMail.open();
    expect(app.providerId, 'aqua_mail');
    expect(app.website, Uri.parse('https://www.aqua-mail.com/'));
    expect(app.androidPackageName, providerCatalog['aqua_mail']!.androidPackage);
    expect(app.customScheme, providerCatalog['aqua_mail']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['aqua_mail']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '1633468505');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'org.kman.AquaMail');
    await checkOpen(app);
  });
  test('FairEmail opens separately from content', () async {
    final app = FairEmail.open();
    expect(app.providerId, 'fair_email');
    expect(app.website, Uri.parse('https://email.faircode.eu/'));
    expect(app.androidPackageName, providerCatalog['fair_email']!.androidPackage);
    expect(app.customScheme, providerCatalog['fair_email']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['fair_email']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(1));
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'eu.faircode.email');
    await checkOpen(app);
  });
  test('K9Mail opens separately from content', () async {
    final app = K9Mail.open();
    expect(app.providerId, 'k9_mail');
    expect(app.website, Uri.parse('https://k9mail.app/'));
    expect(app.androidPackageName, providerCatalog['k9_mail']!.androidPackage);
    expect(app.customScheme, providerCatalog['k9_mail']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['k9_mail']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(1));
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.fsck.k9');
    await checkOpen(app);
  });
  test('SamsungEmail opens separately from content', () async {
    final app = SamsungEmail.open();
    expect(app.providerId, 'samsung_email');
    expect(app.website, Uri.parse('https://www.samsung.com/'));
    expect(app.androidPackageName, providerCatalog['samsung_email']!.androidPackage);
    expect(app.customScheme, providerCatalog['samsung_email']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['samsung_email']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(1));
    expect(
      app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName,
      'com.samsung.android.email.provider',
    );
    await checkOpen(app);
  });
}
