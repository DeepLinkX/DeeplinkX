import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Android listings use the shared application ID validation', () {
    expect(
      () => IndusAppstore.openAppPage(category: 'communication', slug: 'example', packageName: 'org.1bad'),
      throwsArgumentError,
    );
    expect(() => FDroid.openAppPage(packageName: 'org.1bad'), throwsArgumentError);
  });
}
