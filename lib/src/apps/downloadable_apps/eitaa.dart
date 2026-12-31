import 'package:deeplink_x/src/core/core.dart';
import 'package:deeplink_x/src/utils/public_channel.dart';

/// Eitaa destination. Uses the target platform’s registered handler.
final class Eitaa extends ProviderDestination implements Fallbackable {
  Eitaa._(Uri link)
    : super('eitaa', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'ir.eitaa.messenger');

  /// Builds the post destination for Eitaa.
  factory Eitaa.openPost({required String username, required String postId}) {
    if (!isPublicHandle(username) || !isPublicPostId(postId)) {
      throw ArgumentError('Invalid Eitaa destination.');
    }
    return Eitaa._(Uri.parse('https://eitaa.com/$username/$postId'));
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('eitaa');

  @override
  Uri get fallbackLink => website;
}
