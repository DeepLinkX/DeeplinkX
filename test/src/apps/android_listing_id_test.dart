import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Android listings use the shared application ID validation', () {
    expect(() => GalaxyStore.openAppPage(packageName: 'org.1bad'), throwsArgumentError);
    expect(() => RuStore.openAppPage(packageName: 'org.1bad'), throwsArgumentError);
    expect(() => AmazonAppstore.openAppPage(packageName: 'org.1bad'), throwsArgumentError);
  });
}
