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
    expect(() => WhatsAppBusiness.chatInternational(phoneNumber: '00'), throwsArgumentError);
    final action = WhatsAppBusiness.chatInternational(phoneNumber: '+1 (202) 555-0123', message: 'Hi');
    final dl = DeeplinkX(launcherUtil: FakeLauncher(PlatformType.android));
    expect((await dl.launchAction(action)).succeeded, isTrue);
    final intent = action.androidIntentOptions;
    expect(intent.package, 'com.whatsapp.w4b');
    expect(action.appLink, isNull);
    expect(intent.data, 'https://wa.me/12025550123?text=Hi');
    final fail = DeeplinkX(launcherUtil: FakeLauncher(PlatformType.android, openIntent: (_) => false));
    expect((await fail.launchAction(action)).succeeded, isFalse);
  });
}
