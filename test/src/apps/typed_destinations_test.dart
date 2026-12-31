import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('typed actions retain destination identity and reject malformed fields', () {
    expect(Digikala.openProduct(productId: '123').website, Uri.parse('https://www.digikala.com/product/dkp-123/'));
    expect(() => Digikala.openProduct(productId: '../bad'), throwsArgumentError);
    expect(Torob.openProduct(productId: 'example').website, Uri.parse('https://torob.com/p/example/'));
    expect(() => Torob.openProduct(productId: '../bad'), throwsArgumentError);
  });
}
