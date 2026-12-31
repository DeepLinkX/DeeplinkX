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
  test('AppleMusic opens separately from content', () async {
    final app = AppleMusic.open();
    expect(app.macosBundleIdentifier, 'com.apple.Music');
    expect(app.providerId, 'apple_music');
    expect(app.website, Uri.parse('https://music.apple.com/'));
    expect(app.androidPackageName, providerCatalog['apple_music']!.androidPackage);
    expect(app.customScheme, providerCatalog['apple_music']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['apple_music']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '1108187390');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.apple.android.music');
    await checkOpen(app);
  });
  test('Spotify opens separately from content', () async {
    final app = Spotify.open();
    expect(app.macosBundleIdentifier, 'com.spotify.client');
    expect(app.providerId, 'spotify');
    expect(app.website, Uri.parse('https://open.spotify.com/'));
    expect(app.androidPackageName, providerCatalog['spotify']!.androidPackage);
    expect(app.customScheme, providerCatalog['spotify']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['spotify']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '324684580');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.spotify.music');
    await checkOpen(app);
  });
  test('YouTubeMusic opens separately from content', () async {
    final app = YouTubeMusic.open();
    expect(app.providerId, 'you_tube_music');
    expect(app.website, Uri.parse('https://music.youtube.com/'));
    expect(app.androidPackageName, providerCatalog['you_tube_music']!.androidPackage);
    expect(app.customScheme, providerCatalog['you_tube_music']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['you_tube_music']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '1017492454');
    expect(
      app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName,
      'com.google.android.apps.youtube.music',
    );
    await checkOpen(app);
  });
}
