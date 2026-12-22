import 'package:deeplink_x/src/core/core.dart';

/// Etsy destination. Confirm the installed edition handles the link.
final class Etsy extends ProviderDestination implements Fallbackable {
  Etsy._(Uri link)
    : super('etsy', link, {PlatformType.android: link, PlatformType.ios: link}, androidPackageName: 'com.etsy.android');

  /// Opens an existing Etsy link without creating a share or changing access.
  factory Etsy.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'www.etsy.com', 'etsy.com'}.contains(link.host) ||
        !RegExp('^/(?:[a-z-]+/)?(shop|listing)/.+').hasMatch(link.path)) {
      throw ArgumentError('Expected an HTTPS Etsy destination.');
    }
    return Etsy._(link);
  }

  @override
  Uri get fallbackLink => website;
}
