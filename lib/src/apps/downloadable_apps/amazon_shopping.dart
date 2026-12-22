import 'package:deeplink_x/src/core/core.dart';

/// AmazonShopping destination. Confirm the installed edition handles the link.
final class AmazonShopping extends ProviderDestination implements Fallbackable {
  AmazonShopping._(Uri link)
    : super('amazon_shopping', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.amazon.mShop.android.shopping');

  /// Opens an existing AmazonShopping link without creating a share or changing access.
  factory AmazonShopping.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {
          'www.amazon.com',
          'www.amazon.de',
          'www.amazon.co.uk',
          'www.amazon.co.jp',
          'www.amazon.ca',
          'www.amazon.in',
          'www.amazon.fr',
          'www.amazon.it',
          'www.amazon.es',
        }.contains(link.host) ||
        !RegExp(r'^/(?:[^/]+/)?(?:dp|gp/product)/[A-Z0-9]{10}(?:/.*)?$').hasMatch(link.path)) {
      throw ArgumentError('Expected an HTTPS AmazonShopping destination.');
    }
    return AmazonShopping._(link);
  }

  @override
  Uri get fallbackLink => website;
}
