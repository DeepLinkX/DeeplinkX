import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('typed actions retain destination identity and reject malformed fields', () {
    expect(Etsy.openShop(shop: 'example').website, Uri.parse('https://www.etsy.com/shop/example'));
    expect(() => Etsy.openShop(shop: '../bad'), throwsArgumentError);
    expect(Etsy.openListing(listingId: '123').website, Uri.parse('https://www.etsy.com/listing/123'));
    expect(() => Etsy.openListing(listingId: '../bad'), throwsArgumentError);
    expect(Digikala.openProduct(productId: '123').website, Uri.parse('https://www.digikala.com/product/dkp-123/'));
    expect(() => Digikala.openProduct(productId: '../bad'), throwsArgumentError);
    expect(
      AmazonShopping.openProduct(productId: 'B000000001', marketplace: AmazonMarketplace.us).website,
      Uri.parse('https://www.amazon.com/dp/B000000001'),
    );
    expect(
      () => AmazonShopping.openProduct(productId: '../bad', marketplace: AmazonMarketplace.us),
      throwsArgumentError,
    );
    expect(Shop.openProduct(productId: '123').website, Uri.parse('https://shop.app/products/123'));
    expect(() => Shop.openProduct(productId: '../bad'), throwsArgumentError);
    expect(Torob.openProduct(productId: 'example').website, Uri.parse('https://torob.com/p/example/'));
    expect(() => Torob.openProduct(productId: '../bad'), throwsArgumentError);
    expect(
      EBay.openItem(itemId: '123', marketplace: EBayMarketplace.us).website,
      Uri.parse('https://www.ebay.com/itm/123'),
    );
    expect(() => EBay.openItem(itemId: '../bad', marketplace: EBayMarketplace.us), throwsArgumentError);
  });
}
