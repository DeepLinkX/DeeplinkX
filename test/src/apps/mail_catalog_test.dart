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
}
