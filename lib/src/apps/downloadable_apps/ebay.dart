import 'package:deeplink_x/src/core/core.dart';

/// Supported EBay storefronts.
enum EBayMarketplace {
  /// www.ebay.com
  us('www.ebay.com'),

  /// www.ebay.co.uk
  uk('www.ebay.co.uk'),

  /// www.ebay.de
  de('www.ebay.de'),

  /// www.ebay.ca
  ca('www.ebay.ca');

  const EBayMarketplace(this.host);

  /// Canonical marketplace domain.
  final String host;
}

/// EBay destination. Uses the target platform’s registered handler.
final class EBay extends ProviderDestination implements Fallbackable {
  EBay._(Uri link)
    : super('ebay', link, {PlatformType.android: link, PlatformType.ios: link}, androidPackageName: 'com.ebay.mobile');

  /// Builds the item destination for EBay.
  factory EBay.openItem({required String itemId, required EBayMarketplace marketplace}) {
    if (!RegExp(r'^[1-9][0-9]*$').hasMatch(itemId)) {
      throw ArgumentError('Invalid EBay destination.');
    }
    return EBay._(Uri.parse('https://${marketplace.host}/itm/$itemId'));
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('ebay', appleId: '282614216', playListing: true);

  @override
  Uri get fallbackLink => website;
}
