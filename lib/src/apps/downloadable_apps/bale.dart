import 'package:deeplink_x/src/core/core.dart';
import 'package:deeplink_x/src/utils/public_channel.dart';

/// Bale destination. Uses the target platform’s registered handler.
final class Bale extends ProviderDestination implements Fallbackable {
  Bale._(Uri link)
    : super('bale', link, {PlatformType.android: link, PlatformType.ios: link}, androidPackageName: 'ir.nasim');

  /// Builds the profile destination for Bale.
  factory Bale.openProfile({required String username}) {
    if (!isPublicHandle(username)) {
      throw ArgumentError('Invalid Bale destination.');
    }
    return Bale._(Uri.parse('https://ble.ir/$username'));
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('bale');

  @override
  Uri get fallbackLink => website;
}
