import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('typed actions retain destination identity and reject malformed fields', () {
    expect(Sibche.openAppPage(appId: 'example').website, Uri.parse('https://sibche.com/applications/example'));
    expect(() => Sibche.openAppPage(appId: '../bad'), throwsArgumentError);
    expect(Anardoni.openAppPage(appId: 'example').website, Uri.parse('https://anardoni.com/ios/app/example'));
    expect(() => Anardoni.openAppPage(appId: '../bad'), throwsArgumentError);
    expect(SibApp.openAppPage(appId: 'example').website, Uri.parse('https://sibapp.com/applications/example'));
    expect(() => SibApp.openAppPage(appId: '../bad'), throwsArgumentError);
  });
}
