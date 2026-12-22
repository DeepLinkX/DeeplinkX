import 'package:deeplink_x/src/core/core.dart';

/// Aparat destination. Confirm the installed edition handles the link.
final class Aparat extends ProviderDestination implements Fallbackable {
  Aparat._(Uri link)
    : super('aparat', link, {PlatformType.android: link, PlatformType.ios: link}, androidPackageName: 'com.aparat');

  /// Opens an existing Aparat link without creating a share or changing access.
  factory Aparat.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'www.aparat.com', 'aparat.com'}.contains(link.host) ||
        link.pathSegments.where((part) => part.isNotEmpty).isEmpty) {
      throw ArgumentError('Expected an HTTPS Aparat destination.');
    }
    return Aparat._(link);
  }

  @override
  Uri get fallbackLink => website;
}
