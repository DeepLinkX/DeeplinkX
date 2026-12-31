import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('typed actions retain destination identity and reject malformed fields', () {
    expect(
      IndusAppstore.openAppPage(
        category: 'communication',
        slug: 'telegram',
        packageName: 'org.telegram.messenger',
      ).website,
      Uri.parse(
        'https://www.indusappstore.com/apps/communication/telegram/org.telegram.messenger/?id=org.telegram.messenger&page=details',
      ),
    );
    expect(
      () => IndusAppstore.openAppPage(category: '../bad', slug: 'telegram', packageName: 'org.telegram.messenger'),
      throwsArgumentError,
    );
  });
}
