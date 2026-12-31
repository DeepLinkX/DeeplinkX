import 'package:deeplink_x/src/core/core.dart';
import 'package:deeplink_x/src/utils/instance_origin.dart';

/// Mastodon destination. Uses the target platform’s registered handler.
final class Mastodon extends ProviderDestination implements Fallbackable {
  Mastodon._(Uri link)
    : super('mastodon', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'org.joinmastodon.android');

  /// Builds the post destination for Mastodon.
  /// If [homeInstance] is supplied, use the canonical account server and its IDs.
  factory Mastodon.openPost({
    required Uri instance,
    required String username,
    required String postId,
    Uri? homeInstance,
  }) {
    final origin = homeInstance ?? instance;
    if (!isInstanceOrigin(instance) ||
        !isInstanceOrigin(origin) ||
        !RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(username) ||
        !RegExp(r'^[1-9][0-9]*$').hasMatch(postId)) {
      throw ArgumentError('Invalid Mastodon destination.');
    }
    return Mastodon._(Uri.parse('https://${origin.host}/@$username/$postId'));
  }

  /// Builds the profile destination for Mastodon.
  /// If [homeInstance] is supplied, use the canonical account server and its IDs.
  factory Mastodon.openProfile({required Uri instance, required String username, Uri? homeInstance}) {
    final origin = homeInstance ?? instance;
    if (!isInstanceOrigin(instance) || !isInstanceOrigin(origin) || !RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(username)) {
      throw ArgumentError('Invalid Mastodon destination.');
    }
    return Mastodon._(Uri.parse('https://${origin.host}/@$username'));
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('mastodon', appleId: '1571998974', playListing: true);

  @override
  Uri get fallbackLink => website;
}
