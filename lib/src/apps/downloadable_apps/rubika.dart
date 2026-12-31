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

  /// Opens a public Rubika handle using the provider's go.rubika.ir host.
  factory Rubika.openProfile({required String username}) {
    if (!isPublicHandle(username)) {
      throw ArgumentError('Invalid Rubika handle.');
    }
    return Rubika._(Uri.https('go.rubika.ir', '/$username'));
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('rubika');

  @override
  Uri get fallbackLink => website;
}
