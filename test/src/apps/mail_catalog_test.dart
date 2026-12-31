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
  test('Hushmail opens separately from content', () async {
    final app = Hushmail.open();
    expect(providerCatalog[app.providerId]!.actions, ['open']);
    final draft = Hushmail.compose(draft: MailDraft(to: ['reader@example.org']));
    for (final host in PlatformType.values) {
      expect(DeeplinkX(launcherUtil: FakeLauncher(host)).preview(draft), isEmpty);
    }
    expect(app.providerId, 'hushmail');
    expect(app.website, Uri.parse('https://www.hushmail.com/'));
    expect(app.androidPackageName, providerCatalog['hushmail']!.androidPackage);
    expect(app.customScheme, providerCatalog['hushmail']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['hushmail']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(1));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '1008495364');
    await checkOpen(app);
  });
  test('InfomaniakMail opens separately from content', () async {
    final app = InfomaniakMail.open();
    expect(app.providerId, 'infomaniak_mail');
    expect(app.website, Uri.parse('https://mail.infomaniak.com/'));
    expect(app.androidPackageName, providerCatalog['infomaniak_mail']!.androidPackage);
    expect(app.customScheme, providerCatalog['infomaniak_mail']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['infomaniak_mail']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '1622596573');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.infomaniak.mail');
    await checkOpen(app);
  });
  test('MailCom opens separately from content', () async {
    final app = MailCom.open();
    expect(app.providerId, 'mail_com');
    expect(app.website, Uri.parse('https://www.mail.com/'));
    expect(app.androidPackageName, providerCatalog['mail_com']!.androidPackage);
    expect(app.customScheme, providerCatalog['mail_com']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['mail_com']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '461316429');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.mail.mobile.android.mail');
    await checkOpen(app);
  });
  test('MailRu opens separately from content', () async {
    final app = MailRu.open();
    expect(app.providerId, 'mail_ru');
    expect(app.website, Uri.parse('https://e.mail.ru/'));
    expect(app.androidPackageName, providerCatalog['mail_ru']!.androidPackage);
    expect(app.customScheme, providerCatalog['mail_ru']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['mail_ru']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(1));
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'ru.mail.mailapp');
    await checkOpen(app);
  });
  test('MyMail opens separately from content', () async {
    final app = MyMail.open();
    expect(providerCatalog[app.providerId]!.actions, ['open']);
    final draft = MyMail.compose(draft: MailDraft(to: ['reader@example.org']));
    for (final host in PlatformType.values) {
      expect(DeeplinkX(launcherUtil: FakeLauncher(host)).preview(draft), isEmpty);
    }
    expect(app.providerId, 'my_mail');
    expect(app.website, Uri.parse('https://mymail.my.com/'));
    expect(app.androidPackageName, providerCatalog['my_mail']!.androidPackage);
    expect(app.customScheme, providerCatalog['my_mail']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['my_mail']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(1));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '722120997');
    await checkOpen(app);
  });
  test('Shortwave opens separately from content', () async {
    final app = Shortwave.open();
    expect(app.providerId, 'shortwave');
    expect(app.website, Uri.parse('https://app.shortwave.com/'));
    expect(app.androidPackageName, providerCatalog['shortwave']!.androidPackage);
    expect(app.customScheme, providerCatalog['shortwave']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['shortwave']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '1559784681');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.shortwave.android');
    await checkOpen(app);
  });
}
