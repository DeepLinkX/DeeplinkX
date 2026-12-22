import 'package:deeplink_x/src/core/core.dart';

/// Bilibili destination. Confirm the installed edition handles the link.
final class Bilibili extends ProviderDestination implements Fallbackable {
  Bilibili._(Uri link)
    : super('bilibili', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.bstar.intl');

  /// Opens an existing Bilibili link without creating a share or changing access.
  factory Bilibili.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'www.bilibili.tv', 'bilibili.tv'}.contains(link.host) ||
        link.pathSegments.where((part) => part.isNotEmpty).isEmpty) {
      throw ArgumentError('Expected an HTTPS Bilibili destination.');
    }
    return Bilibili._(link);
  }

  @override
  Uri get fallbackLink => website;
}
