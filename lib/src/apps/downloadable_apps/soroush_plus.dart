import 'package:deeplink_x/src/core/core.dart';
import 'package:deeplink_x/src/utils/public_channel.dart';

/// SoroushPlus destination. Uses the target platform’s registered handler.
final class SoroushPlus extends ProviderDestination implements Fallbackable {
  SoroushPlus._(Uri link)
    : super('soroush_plus', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.splus.user');

  /// Builds the profile destination for SoroushPlus.
  factory SoroushPlus.openProfile({required String username}) {
    if (!isPublicHandle(username)) {
      throw ArgumentError('Invalid SoroushPlus destination.');
    }
    return SoroushPlus._(Uri.parse('https://splus.ir/$username'));
  }

  @override
  Uri get fallbackLink => website;
}
