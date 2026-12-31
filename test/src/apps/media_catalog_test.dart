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
  test('PeerTube opens separately from content', () async {
    final app = PeerTube.open();
    expect(app.providerId, 'peer_tube');
    expect(app.website, Uri.parse('https://joinpeertube.org/'));
    expect(app.androidPackageName, providerCatalog['peer_tube']!.androidPackage);
    expect(app.customScheme, providerCatalog['peer_tube']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['peer_tube']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(1));
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'org.framasoft.peertube');
    await checkOpen(app);
  });
  test('SoundCloud opens separately from content', () async {
    final app = SoundCloud.open();
    expect(app.providerId, 'sound_cloud');
    expect(app.website, Uri.parse('https://soundcloud.com/'));
    expect(app.androidPackageName, providerCatalog['sound_cloud']!.androidPackage);
    expect(app.customScheme, providerCatalog['sound_cloud']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['sound_cloud']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '336353151');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.soundcloud.android');
    await checkOpen(app);
  });
}
