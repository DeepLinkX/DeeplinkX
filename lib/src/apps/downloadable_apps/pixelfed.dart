import 'package:deeplink_x/src/core/core.dart';
import 'package:deeplink_x/src/utils/instance_origin.dart';

/// Pixelfed destination. Uses the target platform’s registered handler.
final class Pixelfed extends ProviderDestination implements Fallbackable {
  Pixelfed._(Uri link)
    : super('pixelfed', link, {PlatformType.android: link, PlatformType.ios: link}, androidPackageName: 'com.pixelfed');

  /// Builds the post destination for Pixelfed.
  /// If [homeInstance] is supplied, use the canonical account server and its IDs.
  factory Pixelfed.openPost({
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
      throw ArgumentError('Invalid Pixelfed destination.');
    }
    return Pixelfed._(Uri.parse('https://${origin.host}/p/$username/$postId'));
  }

  /// Builds the profile destination for Pixelfed.
  /// If [homeInstance] is supplied, use the canonical account server and its IDs.
  factory Pixelfed.openProfile({required Uri instance, required String username, Uri? homeInstance}) {
    final origin = homeInstance ?? instance;
    if (!isInstanceOrigin(instance) || !isInstanceOrigin(origin) || !RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(username)) {
      throw ArgumentError('Invalid Pixelfed destination.');
    }
    return Pixelfed._(Uri.parse('https://${origin.host}/$username'));
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('pixelfed', playListing: true);

  @override
  Uri get fallbackLink => website;
}
