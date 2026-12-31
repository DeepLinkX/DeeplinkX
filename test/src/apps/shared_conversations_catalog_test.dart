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
  test('Claude opens separately from content', () async {
    final app = Claude.open();
    expect(app.providerId, 'claude');
    expect(app.website, Uri.parse('https://claude.ai/'));
    expect(app.androidPackageName, providerCatalog['claude']!.androidPackage);
    expect(app.customScheme, providerCatalog['claude']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['claude']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '6473753684');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.anthropic.claude');
    await checkOpen(app);
  });
  test('Gemini opens separately from content', () async {
    final app = Gemini.open();
    expect(app.providerId, 'gemini');
    expect(app.website, Uri.parse('https://gemini.google.com/'));
    expect(app.androidPackageName, providerCatalog['gemini']!.androidPackage);
    expect(app.customScheme, providerCatalog['gemini']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['gemini']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '6477489729');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.google.android.apps.bard');
    await checkOpen(app);
  });
  test('MicrosoftCopilot opens separately from content', () async {
    final app = MicrosoftCopilot.open();
    expect(app.providerId, 'microsoft_copilot');
    expect(app.website, Uri.parse('https://copilot.microsoft.com/'));
    expect(app.androidPackageName, providerCatalog['microsoft_copilot']!.androidPackage);
    expect(app.customScheme, providerCatalog['microsoft_copilot']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['microsoft_copilot']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(1));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '541164041');
    await checkOpen(app);
  });
}
