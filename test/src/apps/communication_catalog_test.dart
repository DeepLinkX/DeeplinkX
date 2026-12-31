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
  test('MicrosoftTeams opens separately from content', () async {
    final app = MicrosoftTeams.open();
    expect(app.macosBundleIdentifier, 'com.microsoft.teams2');
    expect(app.providerId, 'microsoft_teams');
    expect(app.website, Uri.parse('https://teams.microsoft.com/'));
    expect(app.androidPackageName, providerCatalog['microsoft_teams']!.androidPackage);
    expect(app.customScheme, providerCatalog['microsoft_teams']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['microsoft_teams']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '1113153706');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.microsoft.teams');
    await checkOpen(app);
  });
  test('Notion opens separately from content', () async {
    final app = Notion.open();
    expect(app.macosBundleIdentifier, 'notion.id');
    expect(app.providerId, 'notion');
    expect(app.website, Uri.parse('https://www.notion.so/'));
    expect(app.androidPackageName, providerCatalog['notion']!.androidPackage);
    expect(app.customScheme, providerCatalog['notion']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['notion']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '1232780281');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'notion.id');
    await checkOpen(app);
  });
}
