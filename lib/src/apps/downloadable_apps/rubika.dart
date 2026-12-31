import 'package:deeplink_x/src/core/core.dart';
import 'package:deeplink_x/src/utils/public_channel.dart';

/// Rubika destination. Uses the target platform’s registered handler.
final class Rubika extends ProviderDestination implements Fallbackable {
  Rubika._(Uri link)
    : super('rubika', link, {PlatformType.android: link, PlatformType.ios: link}, androidPackageName: 'app.rbmain.a');

  /// Builds the post destination for Rubika.
  factory Rubika.openPost({required String username, required String postId}) {
    if (!isPublicHandle(username) || !isPublicPostId(postId)) {
      throw ArgumentError('Invalid Rubika destination.');
    }
    return Rubika._(Uri.parse('https://rubika.ir/$username/$postId'));
  }

  @override
  Uri get fallbackLink => website;
}
