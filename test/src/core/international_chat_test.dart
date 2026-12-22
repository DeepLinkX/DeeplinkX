import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('normalizes without guessing a country or changing the old API', () {
    final action = WhatsApp.chatInternational(phoneNumber: '+1 (202) 555-0123', message: 'Hi & سلام');
    expect(action.phoneNumber, '12025550123');
    expect(action.fallbackLink.path, '/12025550123');
    expect(action.appLink.queryParameters['text'], 'Hi & سلام');
    expect(WhatsApp.chat(phoneNumber: '+123').phoneNumber, '+123');
    for (final bad in ['', '012', '1x2', '++1', '1234567890123456', '123\n4']) {
      expect(() => WhatsApp.chatInternational(phoneNumber: bad), throwsArgumentError);
    }
  });
}
