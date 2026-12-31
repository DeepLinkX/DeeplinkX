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
  test('Fastmail opens separately from content', () async {
    final app = Fastmail.open();
    expect(app.providerId, 'fastmail');
    expect(app.website, Uri.parse('https://app.fastmail.com/'));
    expect(app.androidPackageName, providerCatalog['fastmail']!.androidPackage);
    expect(app.customScheme, providerCatalog['fastmail']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['fastmail']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '931370077');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.fastmail.app');
    await checkOpen(app);
  });
  test('HeyMail opens separately from content', () async {
    final app = HeyMail.open();
    expect(app.providerId, 'hey_mail');
    expect(app.website, Uri.parse('https://app.hey.com/'));
    expect(app.androidPackageName, providerCatalog['hey_mail']!.androidPackage);
    expect(app.customScheme, providerCatalog['hey_mail']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['hey_mail']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '1506603805');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.basecamp.hey');
    await checkOpen(app);
  });
  test('Superhuman opens separately from content', () async {
    final app = Superhuman.open();
    expect(app.providerId, 'superhuman');
    expect(app.website, Uri.parse('https://mail.superhuman.com/'));
    expect(app.androidPackageName, providerCatalog['superhuman']!.androidPackage);
    expect(app.customScheme, providerCatalog['superhuman']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['superhuman']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '1120837655');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.superhuman.mail');
    await checkOpen(app);
  });
  test('YahooMail opens separately from content', () async {
    final app = YahooMail.open();
    expect(app.providerId, 'yahoo_mail');
    expect(app.website, Uri.parse('https://mail.yahoo.com/'));
    expect(app.androidPackageName, providerCatalog['yahoo_mail']!.androidPackage);
    expect(app.customScheme, providerCatalog['yahoo_mail']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['yahoo_mail']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '577586159');
    expect(
      app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName,
      'com.yahoo.mobile.client.android.mail',
    );
    await checkOpen(app);
  });
}
