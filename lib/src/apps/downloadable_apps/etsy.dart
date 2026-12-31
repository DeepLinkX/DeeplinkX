import 'package:deeplink_x/src/core/core.dart';

/// Etsy destination. Uses the target platform’s registered handler.
final class Etsy extends ProviderDestination implements Fallbackable {
  Etsy._(Uri link)
    : super('etsy', link, {PlatformType.android: link, PlatformType.ios: link}, androidPackageName: 'com.etsy.android');

  /// Builds the shop destination for Etsy.
  factory Etsy.openShop({required String shop}) {
    if (!RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(shop)) {
      throw ArgumentError('Invalid Etsy destination.');
    }
    return Etsy._(Uri.parse('https://www.etsy.com/shop/$shop'));
  }

  /// Builds the listing destination for Etsy.
  factory Etsy.openListing({required String listingId}) {
    if (!RegExp(r'^[1-9][0-9]*$').hasMatch(listingId)) {
      throw ArgumentError('Invalid Etsy destination.');
    }
    return Etsy._(Uri.parse('https://www.etsy.com/listing/$listingId'));
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('etsy', appleId: '477128284', playListing: true);

  @override
  Uri get fallbackLink => website;
}
