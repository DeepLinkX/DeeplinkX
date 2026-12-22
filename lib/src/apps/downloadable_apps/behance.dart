import 'package:deeplink_x/src/core/core.dart';

/// Behance destination. Confirm the installed edition handles the link.
final class Behance extends ProviderDestination implements Fallbackable {
  Behance._(Uri link)
    : super('behance', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.behance.behance');

  /// Opens an existing Behance link without creating a share or changing access.
  factory Behance.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'behance.net', 'www.behance.net'}.contains(link.host) ||
        link.pathSegments.where((part) => part.isNotEmpty).isEmpty) {
      throw ArgumentError('Expected an HTTPS Behance destination.');
    }
    return Behance._(link);
  }

  @override
  Uri get fallbackLink => website;
}
