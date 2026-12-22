import 'package:deeplink_x/src/core/core.dart';

/// EBay destination. Confirm the installed edition handles the link.
final class EBay extends ProviderDestination implements Fallbackable {
  EBay._(Uri link)
    : super('ebay', link, {PlatformType.android: link, PlatformType.ios: link}, androidPackageName: 'com.ebay.mobile');

  /// Opens an existing EBay link without creating a share or changing access.
  factory EBay.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'www.ebay.com', 'www.ebay.co.uk', 'www.ebay.de', 'www.ebay.ca'}.contains(link.host) ||
        !RegExp(r'^/itm/(?:[^/]+/)?[0-9]+/?$').hasMatch(link.path)) {
      throw ArgumentError('Expected an HTTPS EBay destination.');
    }
    return EBay._(link);
  }

  @override
  Uri get fallbackLink => website;
}
