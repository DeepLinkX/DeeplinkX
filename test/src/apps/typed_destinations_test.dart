import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('typed actions retain destination identity and reject malformed fields', () {
    expect(Line.openAccount(account: 'example').website, Uri.parse('https://line.me/R/ti/p/@example'));
    expect(() => Line.openAccount(account: '../bad'), throwsArgumentError);
  });
}
