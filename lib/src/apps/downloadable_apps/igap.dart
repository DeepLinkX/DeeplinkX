import 'package:deeplink_x/src/core/core.dart';
import 'package:deeplink_x/src/utils/public_channel.dart';

/// IGap destination. Uses the target platform’s registered handler.
final class IGap extends ProviderDestination implements Fallbackable {
  IGap._(Uri link)
    : super('igap', link, {PlatformType.android: link, PlatformType.ios: link}, androidPackageName: 'net.igap');

  /// Builds the profile destination for IGap.
  factory IGap.openProfile({required String username}) {
    if (!isPublicHandle(username)) {
      throw ArgumentError('Invalid IGap destination.');
    }
    return IGap._(Uri.parse('https://igap.net/$username'));
  }

  /// Opens a public channel handle. Private invitation URLs are rejected.
  factory IGap.openChannel({required String username}) => IGap.openProfile(username: username);

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('igap');

  @override
  Uri get fallbackLink => website;
}
