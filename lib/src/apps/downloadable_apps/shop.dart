import 'package:deeplink_x/src/core/core.dart';

/// Shop destination. Uses the target platform’s registered handler.
final class Shop extends ProviderDestination implements Fallbackable {
  Shop._(Uri link)
    : super('shop', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.shopify.arrive');

  /// Builds the product destination for Shop.
  factory Shop.openProduct({required String productId}) {
    if (!RegExp(r'^[1-9][0-9]*$').hasMatch(productId)) {
      throw ArgumentError('Invalid Shop destination.');
    }
    return Shop._(Uri.parse('https://shop.app/products/$productId'));
  }

  @override
  Uri get fallbackLink => website;
}
