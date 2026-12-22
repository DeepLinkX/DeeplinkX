import 'package:deeplink_x/src/core/core.dart';

/// Shop destination. Confirm the installed edition handles the link.
final class Shop extends ProviderDestination implements Fallbackable {
  Shop._(Uri link)
    : super('shop', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.shopify.arrive');

  /// Opens an existing Shop link without creating a share or changing access.
  factory Shop.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'shop.app'}.contains(link.host) ||
        !RegExp('^/(products|m|stores)/.+').hasMatch(link.path)) {
      throw ArgumentError('Expected an HTTPS Shop destination.');
    }
    return Shop._(link);
  }

  @override
  Uri get fallbackLink => website;
}
