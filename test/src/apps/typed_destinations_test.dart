import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('typed actions retain destination identity and reject malformed fields', () {
    const id = '9007199254740993';
    for (final value in ['0', '-1', '123?join', '۱۲۳', '1/2']) {
      expect(() => Rubika.openPost(username: 'public_name', postId: value), throwsArgumentError);
    }
    expect(Rubika.openPost(username: 'public_name', postId: id).website.pathSegments.last, id);
    expect(Rubika.openPost(username: 'example', postId: '42').website, Uri.parse('https://rubika.ir/example/42'));
    expect(() => Rubika.openPost(username: '../bad', postId: '42'), throwsArgumentError);
  });
}
