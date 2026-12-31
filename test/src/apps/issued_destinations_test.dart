import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Rubika.openProfile keeps the public handle separate from a nested link', () {
    expect(Rubika.openProfile(username: 'test_name').website, Uri.https('go.rubika.ir', '/test_name'));
    for (final value in ['https://other.example', '../test', 'invite/abc', 'name?token=abc', 'name#post', '']) {
      expect(() => Rubika.openProfile(username: value), throwsArgumentError);
    }
  });
}
