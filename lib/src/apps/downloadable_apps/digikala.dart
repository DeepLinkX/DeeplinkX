import 'package:deeplink_x/src/core/core.dart';

/// Digikala destination. Confirm the installed edition handles the link.
final class Digikala extends ProviderDestination implements Fallbackable {
  Digikala._(Uri link)
    : super('digikala', link, {PlatformType.android: link, PlatformType.ios: link}, androidPackageName: 'com.digikala');

  /// Opens an existing Digikala link without creating a share or changing access.
  factory Digikala.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'www.digikala.com', 'digikala.com'}.contains(link.host) ||
        !RegExp('^/(product/dkp-|seller/|search/).+').hasMatch(link.path)) {
      throw ArgumentError('Expected an HTTPS Digikala destination.');
    }
    return Digikala._(link);
  }

  @override
  Uri get fallbackLink => website;
}
