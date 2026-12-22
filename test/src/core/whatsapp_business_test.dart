import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x/testing.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('opens WhatsApp Business and routes the action', () async {
    final app = WhatsAppBusiness.open();
    expect(app.providerId, 'whatsapp_business');
    expect(app.storeActions.first.platform, PlatformType.android);
    expect(app.androidPackageName, 'com.whatsapp.w4b');
    expect(app.macosBundleIdentifier, isNull);
    expect(app.customScheme, 'whatsapp-smb');
    expect(app.supportedPlatforms, containsAll([PlatformType.android, PlatformType.ios]));
    final apple = app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single;
    expect(apple.appId, '1386412985');
    for (final platform in PlatformType.values) {
      final client = DeeplinkX(launcherUtil: FakeLauncher(platform));
      final native = platform == PlatformType.android || platform == PlatformType.ios;
      expect(client.preview(app), [if (native) DeeplinkRoute.app, DeeplinkRoute.web]);
      final result = await client.launchApp(app) as DeeplinkLaunchSucceeded;
      expect(result.usedFallback, !native);
    }
    expect(DeeplinkX(platformType: PlatformType.ios).preview(app, fallback: DeeplinkFallback.storeOnly), [
      DeeplinkRoute.app,
      DeeplinkRoute.store,
    ]);
    expect(app.website.toString(), 'https://www.whatsapp.com/business/');
    expect(() => WhatsAppBusiness.shareText(text: ' '), throwsArgumentError);
    final action = WhatsAppBusiness.shareText(text: 'Hello');
    expect(action, isA<ShareAction>());
    final dl = DeeplinkX(launcherUtil: FakeLauncher(PlatformType.android));
    expect((await dl.launchAction(action)).succeeded, isTrue);
    final intent = action.androidIntentOptions;
    expect(intent.package, 'com.whatsapp.w4b');
    expect(action.appLink.scheme, 'whatsapp-smb');
    expect(action.appLink.host, 'send');
    expect(action.appLink.queryParameters, {'text': 'Hello'});
    for (final host in PlatformType.values) {
      final sent = <Uri>[];
      final client = DeeplinkX(
        launcherUtil: FakeLauncher(
          host,
          openUrl: (uri) {
            sent.add(uri);
            return true;
          },
        ),
      );
      expect(client.preview(action), [
        if (host == PlatformType.android) DeeplinkRoute.intent,
        if (host == PlatformType.ios) DeeplinkRoute.appLink,
      ]);
      await client.launchAction(action);
      expect(sent, [if (host == PlatformType.ios) action.appLink]);
    }
    final missing = DeeplinkX(launcherUtil: FakeLauncher(PlatformType.ios, installed: (_) => false));
    expect((await missing.launchAction(action)).succeeded, isFalse);
    expect(intent.type, 'text/plain');
    expect(intent.arguments?['android.intent.extra.TEXT'], 'Hello');
    final fail = DeeplinkX(launcherUtil: FakeLauncher(PlatformType.android, openIntent: (_) => false));
    expect((await fail.launchAction(action)).succeeded, isFalse);
  });
}
