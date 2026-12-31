import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('typed actions retain destination identity and reject malformed fields', () {
    expect(TransitJourney.openRegion(region: 'example').website, Uri.parse('https://transitapp.com/en/region/example'));
    expect(() => TransitJourney.openRegion(region: '../bad'), throwsArgumentError);
    expect(
      NavitimeJourney.openPoint(nodeId: '00006668').website,
      Uri.parse('https://www.navitime.co.jp/poi?node=00006668'),
    );
    expect(() => NavitimeJourney.openPoint(nodeId: '../bad'), throwsArgumentError);
  });
}
