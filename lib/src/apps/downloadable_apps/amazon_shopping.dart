import 'package:deeplink_x/src/core/core.dart';

/// Supported AmazonShopping storefronts.
enum AmazonMarketplace {
  /// www.amazon.com
  us('www.amazon.com'),

  /// www.amazon.co.uk
  uk('www.amazon.co.uk'),

  /// www.amazon.de
  de('www.amazon.de'),

  /// www.amazon.ca
  ca('www.amazon.ca'),

  /// www.amazon.co.jp
  jp('www.amazon.co.jp'),

  /// www.amazon.fr
  fr('www.amazon.fr'),

  /// www.amazon.es
  es('www.amazon.es'),

  /// www.amazon.it
  it('www.amazon.it'),

  /// www.amazon.in
  india('www.amazon.in');

  const AmazonMarketplace(this.host);

  /// Canonical marketplace domain.
  final String host;
}

/// AmazonShopping destination. Uses the target platform’s registered handler.
final class AmazonShopping extends ProviderDestination implements Fallbackable {
  AmazonShopping._(Uri link)
    : super('amazon_shopping', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.amazon.mShop.android.shopping');

  /// Builds the product destination for AmazonShopping.
  factory AmazonShopping.openProduct({required String productId, required AmazonMarketplace marketplace}) {
    if (!RegExp(r'^[A-Z0-9]{10}$').hasMatch(productId)) {
      throw ArgumentError('Invalid AmazonShopping destination.');
    }
    return AmazonShopping._(Uri.parse('https://${marketplace.host}/dp/$productId'));
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('amazon_shopping', appleId: '297606951', playListing: true);

  @override
  Uri get fallbackLink => website;
}
