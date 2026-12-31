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
  test('Line opens separately from content', () async {
    final app = Line.open();
    expect(app.providerId, 'line');
    expect(app.website, Uri.parse('https://line.me/'));
    expect(app.androidPackageName, providerCatalog['line']!.androidPackage);
    expect(app.customScheme, providerCatalog['line']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['line']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '443904275');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'jp.naver.line.android');
    await checkOpen(app);
  });
  test('Viber opens separately from content', () async {
    final app = Viber.open();
    expect(app.providerId, 'viber');
    expect(app.website, Uri.parse('https://www.viber.com/'));
    expect(app.androidPackageName, providerCatalog['viber']!.androidPackage);
    expect(app.customScheme, providerCatalog['viber']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['viber']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '382617920');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.viber.voip');
    await checkOpen(app);
  });
}
