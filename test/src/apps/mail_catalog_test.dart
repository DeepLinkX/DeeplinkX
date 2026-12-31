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
  test('BlueMail opens separately from content', () async {
    final app = BlueMail.open();
    expect(app.providerId, 'blue_mail');
    expect(app.website, Uri.parse('https://bluemail.me/'));
    expect(app.androidPackageName, providerCatalog['blue_mail']!.androidPackage);
    expect(app.customScheme, providerCatalog['blue_mail']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['blue_mail']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '1063729305');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'me.bluemail.mail');
    await checkOpen(app);
  });
  test('CanaryMail opens separately from content', () async {
    final app = CanaryMail.open();
    expect(app.providerId, 'canary_mail');
    expect(app.website, Uri.parse('https://canarymail.io/'));
    expect(app.androidPackageName, providerCatalog['canary_mail']!.androidPackage);
    expect(app.customScheme, providerCatalog['canary_mail']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['canary_mail']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '1155470386');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'io.canarymail.android');
    await checkOpen(app);
  });
  test('EdisonMail opens separately from content', () async {
    final app = EdisonMail.open();
    expect(app.providerId, 'edison_mail');
    expect(app.website, Uri.parse('https://www.edisonmail.com/'));
    expect(app.androidPackageName, providerCatalog['edison_mail']!.androidPackage);
    expect(app.customScheme, providerCatalog['edison_mail']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['edison_mail']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '922793622');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.easilydo.mail');
    await checkOpen(app);
  });
  test('NineMail opens separately from content', () async {
    final app = NineMail.open();
    expect(app.providerId, 'nine_mail');
    expect(app.website, Uri.parse('https://www.9folders.com/'));
    expect(app.androidPackageName, providerCatalog['nine_mail']!.androidPackage);
    expect(app.customScheme, providerCatalog['nine_mail']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['nine_mail']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(1));
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.ninefolders.hd3');
    await checkOpen(app);
  });
}
