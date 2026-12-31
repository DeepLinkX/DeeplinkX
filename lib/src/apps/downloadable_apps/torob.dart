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

  @override
  Uri get fallbackLink => website;
}
