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
  test('Signal opens separately from content', () async {
    final app = Signal.open();
    expect(app.providerId, 'signal');
    expect(app.website, Uri.parse('https://signal.org/'));
    expect(app.androidPackageName, providerCatalog['signal']!.androidPackage);
    expect(app.customScheme, providerCatalog['signal']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['signal']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '874139669');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'org.thoughtcrime.securesms');
    await checkOpen(app);
  });
}
