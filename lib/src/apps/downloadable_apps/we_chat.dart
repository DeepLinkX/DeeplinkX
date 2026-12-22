import 'package:deeplink_x/src/core/core.dart';

/// WeChat destination. Confirm the installed edition handles the link.
final class WeChat extends ProviderDestination implements Fallbackable {
  WeChat._(Uri link)
    : super('we_chat', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.tencent.mm');

  /// Opens an existing WeChat link without creating a share or changing access.
  factory WeChat.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'mp.weixin.qq.com'}.contains(link.host) ||
        !RegExp(r'^/s(?:/[^/]+)?$').hasMatch(link.path)) {
      throw ArgumentError('Expected an HTTPS WeChat destination.');
    }
    return WeChat._(link);
  }

  @override
  Uri get fallbackLink => website;
}
