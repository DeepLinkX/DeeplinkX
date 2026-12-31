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
  test('KakaoTalk opens separately from content', () async {
    final app = KakaoTalk.open();
    expect(app.providerId, 'kakao_talk');
    expect(app.website, Uri.parse('https://www.kakaocorp.com/'));
    expect(app.androidPackageName, providerCatalog['kakao_talk']!.androidPackage);
    expect(app.customScheme, providerCatalog['kakao_talk']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['kakao_talk']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '362057947');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.kakao.talk');
    await checkOpen(app);
  });
  test('WeChat opens separately from content', () async {
    final app = WeChat.open();
    expect(app.providerId, 'we_chat');
    expect(app.website, Uri.parse('https://www.wechat.com/'));
    expect(app.androidPackageName, providerCatalog['we_chat']!.androidPackage);
    expect(app.customScheme, providerCatalog['we_chat']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['we_chat']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '414478124');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.tencent.mm');
    await checkOpen(app);
  });
  test('Zalo opens separately from content', () async {
    final app = Zalo.open();
    expect(app.providerId, 'zalo');
    expect(app.website, Uri.parse('https://zalo.me/'));
    expect(app.androidPackageName, providerCatalog['zalo']!.androidPackage);
    expect(app.customScheme, providerCatalog['zalo']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['zalo']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '579523206');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.zing.zalo');
    await checkOpen(app);
  });
}
