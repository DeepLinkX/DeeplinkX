import 'package:deeplink_x/src/core/core.dart';

/// Digikala destination. Uses the target platform’s registered handler.
final class Digikala extends ProviderDestination implements Fallbackable {
  Digikala._(Uri link)
    : super('digikala', link, {PlatformType.android: link, PlatformType.ios: link}, androidPackageName: 'com.digikala');

  /// Builds the product destination for Digikala.
  factory Digikala.openProduct({required String productId}) {
    if (!RegExp(r'^[1-9][0-9]*$').hasMatch(productId)) {
      throw ArgumentError('Invalid Digikala destination.');
    }
    return Digikala._(Uri.parse('https://www.digikala.com/product/dkp-$productId/'));
  }

  @override
  Uri get fallbackLink => website;
}
