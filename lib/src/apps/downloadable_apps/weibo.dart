import 'package:deeplink_x/src/core/core.dart';

/// Weibo destination. Uses the target platform’s registered handler.
final class Weibo extends ProviderDestination implements Fallbackable {
  Weibo._(Uri link)
    : super('weibo', link, {PlatformType.android: link, PlatformType.ios: link}, androidPackageName: 'com.sina.weibo');

  /// Builds the post destination for Weibo.
  factory Weibo.openPost({required String ownerId, required String postId}) {
    if (!RegExp(r'^[1-9][0-9]*$').hasMatch(ownerId) || !RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(postId)) {
      throw ArgumentError('Invalid Weibo destination.');
    }
    return Weibo._(Uri.parse('https://weibo.com/$ownerId/$postId'));
  }

  /// Builds the profile destination for Weibo.
  factory Weibo.openProfile({required String userId}) {
    if (!RegExp(r'^[1-9][0-9]*$').hasMatch(userId)) {
      throw ArgumentError('Invalid Weibo destination.');
    }
    return Weibo._(Uri.parse('https://weibo.com/u/$userId'));
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('weibo', appleId: '350962117', playListing: true);

  @override
  Uri get fallbackLink => website;
}
