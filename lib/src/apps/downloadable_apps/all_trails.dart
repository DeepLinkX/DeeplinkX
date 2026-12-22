import 'package:deeplink_x/src/core/core.dart';

/// AllTrails destination. Confirm the installed edition handles the link.
final class AllTrails extends ProviderDestination implements Fallbackable {
  AllTrails._(Uri link)
    : super('all_trails', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.alltrails.alltrails');

  /// Opens an existing AllTrails link without creating a share or changing access.
  factory AllTrails.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'www.alltrails.com', 'alltrails.com'}.contains(link.host) ||
        !RegExp('^/(?:[a-z]{2}(?:-[A-Z]{2})?/)?(?:trail|explore|maps|map)/.+').hasMatch(link.path)) {
      throw ArgumentError('Expected an HTTPS AllTrails destination.');
    }
    return AllTrails._(link);
  }

  @override
  Uri get fallbackLink => website;
}
