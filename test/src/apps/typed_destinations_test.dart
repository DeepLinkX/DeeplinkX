import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('typed actions retain destination identity and reject malformed fields', () {
    expect(
      EpicGamesStore.openAppPage(locale: 'en-US', productSlug: 'example').website,
      Uri.parse('https://store.epicgames.com/en-US/p/example'),
    );
    expect(() => EpicGamesStore.openAppPage(locale: '../bad', productSlug: 'example'), throwsArgumentError);
  });
}
