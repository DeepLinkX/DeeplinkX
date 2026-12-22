import 'package:deeplink_x/src/core/core.dart';

/// Weibo destination. Confirm the installed edition handles the link.
final class Weibo extends ProviderDestination implements Fallbackable {
  Weibo._(Uri link)
    : super('weibo', link, {PlatformType.android: link, PlatformType.ios: link}, androidPackageName: 'com.sina.weibo');

  /// Opens an existing Weibo link without creating a share or changing access.
  factory Weibo.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'weibo.com', 'www.weibo.com', 'm.weibo.cn'}.contains(link.host) ||
        link.pathSegments.where((part) => part.isNotEmpty).isEmpty) {
      throw ArgumentError('Expected an HTTPS Weibo destination.');
    }
    return Weibo._(link);
  }

  @override
  Uri get fallbackLink => website;
}
