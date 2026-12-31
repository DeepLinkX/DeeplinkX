import 'package:deeplink_x/src/core/core.dart';

/// Torob destination. Uses the target platform’s registered handler.
final class Torob extends ProviderDestination implements Fallbackable {
  Torob._(Uri link)
    : super('torob', link, {PlatformType.android: link, PlatformType.ios: link}, androidPackageName: 'ir.torob');

  /// Builds the product destination for Torob.
  factory Torob.openProduct({required String productId}) {
    if (!RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(productId)) {
      throw ArgumentError('Invalid Torob destination.');
    }
    return Torob._(Uri.parse('https://torob.com/p/$productId/'));
  }

  /// Preserves the provider-issued comparison link, including its query and fragment.
  /// Only the provider can confirm which item the link resolves to.
  factory Torob.openComparison({required Uri link}) => Torob._issued(link);

  factory Torob._issued(Uri link) {
    if (!link.isScheme('https') ||
        link.authority != 'torob.com' ||
        !RegExp(r'^/p/[a-zA-Z0-9_-]+(?:/[^/]+)?/?$').hasMatch(link.path) ||
        link.pathSegments.any((segment) => segment.contains(RegExp(r'[\x00-\x1f\x2f\x5c]')))) {
      throw ArgumentError('Expected an issued Torob link.');
    }
    return Torob._(link);
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('torob');

  @override
  Uri get fallbackLink => website;
}
