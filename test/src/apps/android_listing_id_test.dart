import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Android listings use the shared application ID validation', () {
    expect(() => XiaomiGetApps.openAppPage(packageName: 'org.1bad'), throwsArgumentError);
    expect(() => VivoAppStore.openAppPage(packageName: 'org.1bad'), throwsArgumentError);
    expect(() => OppoAppMarket.openAppPage(packageName: 'org.1bad'), throwsArgumentError);
  });
}
