import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('typed actions retain destination identity and reject malformed fields', () {
    expect(Messenger.openChat(username: 'example').website, Uri.parse('https://m.me/example'));
    expect(() => Messenger.openChat(username: '../bad'), throwsArgumentError);
  });
}
