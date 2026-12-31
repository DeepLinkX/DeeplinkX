import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('typed actions retain destination identity and reject malformed fields', () {
    expect(
      TencentMyApp.openAppPage(packageName: 'com.tencent.mm').website,
      Uri.parse('https://sj.qq.com/appdetail/com.tencent.mm'),
    );
    expect(() => TencentMyApp.openAppPage(packageName: '../bad'), throwsArgumentError);
    expect(
      Aptoide.openAppPage(slug: 'org-telegram-messenger-web', language: 'en').website,
      Uri.parse('https://org-telegram-messenger-web.en.aptoide.com/app'),
    );
    expect(() => Aptoide.openAppPage(slug: '../bad', language: 'en'), throwsArgumentError);
  });
}
