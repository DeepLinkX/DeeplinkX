import 'package:deeplink_x/src/core/core.dart';

/// VK destination. Confirm the installed edition handles the link.
final class VK extends ProviderDestination implements Fallbackable {
  VK._(Uri link)
    : super('vk', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.vkontakte.android');

  /// Opens an existing VK link without creating a share or changing access.
  factory VK.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'vk.com', 'vk.ru', 'm.vk.com'}.contains(link.host) ||
        link.pathSegments.where((part) => part.isNotEmpty).isEmpty) {
      throw ArgumentError('Expected an HTTPS VK destination.');
    }
    return VK._(link);
  }

  @override
  Uri get fallbackLink => website;
}
