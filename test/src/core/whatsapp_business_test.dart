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
    expect(app.customScheme, isNull);
    expect(app.website.toString(), 'https://www.whatsapp.com/business/');
    expect(() => WhatsAppBusiness.shareText(text: ' '), throwsArgumentError);
    final action = WhatsAppBusiness.shareText(text: 'Hello');
    final dl = DeeplinkX(launcherUtil: FakeLauncher(PlatformType.android));
    expect((await dl.launchAction(action)).succeeded, isTrue);
    final intent = action.androidIntentOptions;
    expect(intent.package, 'com.whatsapp.w4b');
    expect(action.appLink, isNull);
    expect(intent.type, 'text/plain');
    expect(intent.arguments?['android.intent.extra.TEXT'], 'Hello');
    final fail = DeeplinkX(launcherUtil: FakeLauncher(PlatformType.android, openIntent: (_) => false));
    expect((await fail.launchAction(action)).succeeded, isFalse);
  });
}
