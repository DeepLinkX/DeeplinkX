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
}
