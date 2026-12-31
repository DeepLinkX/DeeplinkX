import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('IGap.openChannel keeps the public handle separate from a nested link', () {
    expect(IGap.openChannel(username: 'test_name').website, Uri.https('igap.net', '/test_name'));
    for (final value in ['https://other.example', '../test', 'invite/abc', 'name?token=abc', 'name#post', '']) {
      expect(() => IGap.openChannel(username: value), throwsArgumentError);
    }
  });
  test('Rubika.openProfile keeps the public handle separate from a nested link', () {
    expect(Rubika.openProfile(username: 'test_name').website, Uri.https('go.rubika.ir', '/test_name'));
    for (final value in ['https://other.example', '../test', 'invite/abc', 'name?token=abc', 'name#post', '']) {
      expect(() => Rubika.openProfile(username: value), throwsArgumentError);
    }
  });
  test('SoroushPlus.openChannel keeps the public handle separate from a nested link', () {
    expect(SoroushPlus.openChannel(username: 'test_name').website, Uri.https('splus.ir', '/test_name'));
    for (final value in ['https://other.example', '../test', 'invite/abc', 'name?token=abc', 'name#post', '']) {
      expect(() => SoroushPlus.openChannel(username: value), throwsArgumentError);
    }
  });
}
