import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('public post IDs preserve digits and cannot be replaced with invitation URLs', () {
    const id = '9007199254740993';
    expect(Eitaa.openPost(username: 'public_name', postId: id).website.pathSegments.last, id);
    expect(Rubika.openPost(username: 'public_name', postId: id).website.pathSegments.last, id);
    for (final value in ['0', '-1', '123?join', '۱۲۳', '1/2']) {
      expect(() => Eitaa.openPost(username: 'public_name', postId: value), throwsArgumentError);
      expect(() => Rubika.openPost(username: 'public_name', postId: value), throwsArgumentError);
    }
    for (final value in ['user#post', 'user?token=secret', 'https://other.example', '../user']) {
      expect(() => Bale.openProfile(username: value), throwsArgumentError);
      expect(() => IGap.openProfile(username: value), throwsArgumentError);
      expect(() => SoroushPlus.openProfile(username: value), throwsArgumentError);
    }
  });
  test('typed actions retain destination identity and reject malformed fields', () {
    expect(IGap.openProfile(username: 'example').website, Uri.parse('https://igap.net/example'));
    expect(() => IGap.openProfile(username: '../bad'), throwsArgumentError);
    expect(Eitaa.openPost(username: 'example', postId: '42').website, Uri.parse('https://eitaa.com/example/42'));
    expect(() => Eitaa.openPost(username: '../bad', postId: '42'), throwsArgumentError);
    expect(Rubika.openPost(username: 'example', postId: '42').website, Uri.parse('https://rubika.ir/example/42'));
    expect(() => Rubika.openPost(username: '../bad', postId: '42'), throwsArgumentError);
    expect(SoroushPlus.openProfile(username: 'example').website, Uri.parse('https://splus.ir/example'));
    expect(() => SoroushPlus.openProfile(username: '../bad'), throwsArgumentError);
    expect(Bale.openProfile(username: 'example').website, Uri.parse('https://ble.ir/example'));
    expect(() => Bale.openProfile(username: '../bad'), throwsArgumentError);
  });
}
