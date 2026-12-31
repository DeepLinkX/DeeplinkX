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
  test('GmxMail opens separately from content', () async {
    final app = GmxMail.open();
    expect(app.providerId, 'gmx_mail');
    expect(app.website, Uri.parse('https://www.gmx.com/'));
    expect(app.androidPackageName, providerCatalog['gmx_mail']!.androidPackage);
    expect(app.customScheme, providerCatalog['gmx_mail']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['gmx_mail']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '417352269');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'de.gmx.mobile.android.mail');
    await checkOpen(app);
  });
  test('TutaMail opens separately from content', () async {
    final app = TutaMail.open();
    expect(app.providerId, 'tuta_mail');
    expect(app.website, Uri.parse('https://app.tuta.com/'));
    expect(app.androidPackageName, providerCatalog['tuta_mail']!.androidPackage);
    expect(app.customScheme, providerCatalog['tuta_mail']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['tuta_mail']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '922429609');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'de.tutao.tutanota');
    await checkOpen(app);
  });
  test('WebDeMail opens separately from content', () async {
    final app = WebDeMail.open();
    expect(app.providerId, 'web_de_mail');
    expect(app.website, Uri.parse('https://web.de/'));
    expect(app.androidPackageName, providerCatalog['web_de_mail']!.androidPackage);
    expect(app.customScheme, providerCatalog['web_de_mail']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['web_de_mail']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '368948250');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'de.web.mobile.android.mail');
    await checkOpen(app);
  });
  test('YandexMail opens separately from content', () async {
    final app = YandexMail.open();
    expect(app.providerId, 'yandex_mail');
    expect(app.website, Uri.parse('https://mail.yandex.ru/'));
    expect(app.androidPackageName, providerCatalog['yandex_mail']!.androidPackage);
    expect(app.customScheme, providerCatalog['yandex_mail']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['yandex_mail']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '441785419');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'ru.yandex.mail');
    await checkOpen(app);
  });
  test('ZohoMail opens separately from content', () async {
    final app = ZohoMail.open();
    expect(app.providerId, 'zoho_mail');
    expect(app.website, Uri.parse('https://mail.zoho.com/'));
    expect(app.androidPackageName, providerCatalog['zoho_mail']!.androidPackage);
    expect(app.customScheme, providerCatalog['zoho_mail']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['zoho_mail']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '909262651');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.zoho.mail');
    await checkOpen(app);
  });
}
