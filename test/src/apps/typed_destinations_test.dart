import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('typed actions retain destination identity and reject malformed fields', () {
    expect(IGap.openProfile(username: 'example').website, Uri.parse('https://igap.net/example'));
    expect(() => IGap.openProfile(username: '../bad'), throwsArgumentError);
    expect(SoroushPlus.openProfile(username: 'example').website, Uri.parse('https://splus.ir/example'));
    expect(() => SoroushPlus.openProfile(username: '../bad'), throwsArgumentError);
  });
}
