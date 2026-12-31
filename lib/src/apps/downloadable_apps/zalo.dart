import 'package:deeplink_x/src/core/core.dart';

/// Zalo destination. Uses the target platform’s registered handler.
final class Zalo extends ProviderDestination implements Fallbackable {
  Zalo._(Uri link)
    : super('zalo', link, {PlatformType.android: link, PlatformType.ios: link}, androidPackageName: 'com.zing.zalo');

  /// Builds the profile destination for Zalo.
  factory Zalo.openProfile({required String username}) {
    if (!RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(username)) {
      throw ArgumentError('Invalid Zalo destination.');
    }
    return Zalo._(Uri.parse('https://zalo.me/$username'));
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('zalo', appleId: '579523206', playListing: true);

  @override
  Uri get fallbackLink => website;
}
