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

  /// Preserves the provider-issued product variant link, including its query and fragment.
  /// Only the provider can confirm which item the link resolves to.
  factory Digikala.openProductVariant({required Uri link}) => Digikala._issued(link);

  factory Digikala._issued(Uri link) {
    if (!link.isScheme('https') ||
        link.authority != 'www.digikala.com' ||
        !RegExp(r'^/product/dkp-[1-9][0-9]*(?:/[^/]+)?/?$').hasMatch(link.path) ||
        link.pathSegments.any((segment) => segment.contains(RegExp(r'[\x00-\x1f\x2f\x5c]')))) {
      throw ArgumentError('Expected an issued Digikala link.');
    }
    return Digikala._(link);
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('digikala');

  @override
  Uri get fallbackLink => website;
}
