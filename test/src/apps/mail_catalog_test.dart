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
  test('EmClient opens separately from content', () async {
    final app = EmClient.open();
    expect(app.providerId, 'em_client');
    expect(app.website, Uri.parse('https://www.emclient.com/'));
    expect(app.androidPackageName, providerCatalog['em_client']!.androidPackage);
    expect(app.customScheme, providerCatalog['em_client']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['em_client']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '1561166404');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.emclient.mailclient');
    await checkOpen(app);
  });
  test('Mailbird opens separately from content', () async {
    final app = Mailbird.open();
    expect(app.providerId, 'mailbird');
    expect(app.website, Uri.parse('https://www.getmailbird.com/'));
    expect(app.androidPackageName, providerCatalog['mailbird']!.androidPackage);
    expect(app.customScheme, providerCatalog['mailbird']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['mailbird']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(0));

    await checkOpen(app);
  });
  test('Polymail opens separately from content', () async {
    final app = Polymail.open();
    expect(app.providerId, 'polymail');
    expect(app.website, Uri.parse('https://polymail.io/'));
    expect(app.androidPackageName, providerCatalog['polymail']!.androidPackage);
    expect(app.customScheme, providerCatalog['polymail']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['polymail']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(1));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '1082058386');
    await checkOpen(app);
  });
  test('SpikeMail opens separately from content', () async {
    final app = SpikeMail.open();
    expect(app.providerId, 'spike_mail');
    expect(app.website, Uri.parse('https://www.spikenow.com/'));
    expect(app.androidPackageName, providerCatalog['spike_mail']!.androidPackage);
    expect(app.customScheme, providerCatalog['spike_mail']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['spike_mail']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '707452888');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.pingapp.app');
    await checkOpen(app);
  });
}
