import 'package:deeplink_x/src/core/core.dart';

/// Patreon destination. Confirm the installed edition handles the link.
final class Patreon extends ProviderDestination implements Fallbackable {
  Patreon._(Uri link)
    : super('patreon', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.patreon.android');

  /// Opens an existing Patreon link without creating a share or changing access.
  factory Patreon.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'patreon.com', 'www.patreon.com'}.contains(link.host) ||
        link.pathSegments.where((part) => part.isNotEmpty).isEmpty) {
      throw ArgumentError('Expected an HTTPS Patreon destination.');
    }
    return Patreon._(link);
  }

  @override
  Uri get fallbackLink => website;
}
