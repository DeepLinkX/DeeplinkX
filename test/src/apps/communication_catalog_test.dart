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
  test('GoogleMeet opens separately from content', () async {
    final app = GoogleMeet.open();
    expect(app.providerId, 'google_meet');
    expect(app.website, Uri.parse('https://meet.google.com/'));
    expect(app.androidPackageName, providerCatalog['google_meet']!.androidPackage);
    expect(app.customScheme, providerCatalog['google_meet']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['google_meet']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '1096918571');
    expect(
      app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName,
      'com.google.android.apps.tachyon',
    );
    await checkOpen(app);
  });
  test('JitsiMeet opens separately from content', () async {
    final app = JitsiMeet.open();
    expect(app.providerId, 'jitsi_meet');
    expect(app.website, Uri.parse('https://meet.jit.si/'));
    expect(app.androidPackageName, providerCatalog['jitsi_meet']!.androidPackage);
    expect(app.customScheme, providerCatalog['jitsi_meet']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['jitsi_meet']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '1165103905');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'org.jitsi.meet');
    await checkOpen(app);
  });
  test('Webex opens separately from content', () async {
    final app = Webex.open();
    expect(app.providerId, 'webex');
    expect(app.website, Uri.parse('https://www.webex.com/'));
    expect(app.androidPackageName, providerCatalog['webex']!.androidPackage);
    expect(app.customScheme, providerCatalog['webex']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['webex']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '833967564');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.cisco.wx2.android');
    await checkOpen(app);
  });
}
