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
  test('Betterbird opens separately from content', () async {
    final app = Betterbird.open();
    expect(app.providerId, 'betterbird');
    expect(app.website, Uri.parse('https://www.betterbird.eu/'));
    expect(app.androidPackageName, providerCatalog['betterbird']!.androidPackage);
    expect(app.customScheme, providerCatalog['betterbird']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['betterbird']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(0));

    await checkOpen(app);
  });
  test('Mailspring opens separately from content', () async {
    final app = Mailspring.open();
    expect(app.providerId, 'mailspring');
    expect(app.website, Uri.parse('https://www.getmailspring.com/'));
    expect(app.androidPackageName, providerCatalog['mailspring']!.androidPackage);
    expect(app.customScheme, providerCatalog['mailspring']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['mailspring']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(0));

    await checkOpen(app);
  });
  test('Thunderbird opens separately from content', () async {
    final app = Thunderbird.open();
    expect(app.providerId, 'thunderbird');
    expect(app.website, Uri.parse('https://www.thunderbird.net/'));
    expect(app.androidPackageName, providerCatalog['thunderbird']!.androidPackage);
    expect(app.customScheme, providerCatalog['thunderbird']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['thunderbird']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(1));
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'net.thunderbird.android');
    await checkOpen(app);
  });
}
