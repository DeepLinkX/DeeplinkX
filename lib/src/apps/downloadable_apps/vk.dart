import 'package:deeplink_x/src/core/core.dart';

/// VK destination. Uses the target platform’s registered handler.
final class VK extends ProviderDestination implements Fallbackable {
  VK._(Uri link)
    : super('vk', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.vkontakte.android');

  /// Builds the post destination for VK.
  factory VK.openPost({required String ownerId, required String postId}) {
    if (!RegExp(r'^-?[1-9][0-9]*$').hasMatch(ownerId) || !RegExp(r'^[1-9][0-9]*$').hasMatch(postId)) {
      throw ArgumentError('Invalid VK destination.');
    }
    return VK._(Uri.parse('https://vk.com/wall${ownerId}_$postId'));
  }

  /// Builds the profile destination for VK.
  factory VK.openProfile({required String userId}) {
    if (!RegExp(r'^[1-9][0-9]*$').hasMatch(userId)) {
      throw ArgumentError('Invalid VK destination.');
    }
    return VK._(Uri.parse('https://vk.com/id$userId'));
  }

  /// Builds the community destination for VK.
  factory VK.openCommunity({required String communityId}) {
    if (!RegExp(r'^[1-9][0-9]*$').hasMatch(communityId)) {
      throw ArgumentError('Invalid VK destination.');
    }
    return VK._(Uri.parse('https://vk.com/club$communityId'));
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('vk', playListing: true);

  @override
  Uri get fallbackLink => website;
}
