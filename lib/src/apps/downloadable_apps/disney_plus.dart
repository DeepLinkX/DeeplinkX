import 'package:deeplink_x/src/core/core.dart';

/// DisneyPlus destination. Confirm the installed edition handles the link.
final class DisneyPlus extends ProviderDestination implements Fallbackable {
  DisneyPlus._(Uri link)
    : super('disney_plus', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.disney.disneyplus');

  /// Opens an existing DisneyPlus link without creating a share or changing access.
  factory DisneyPlus.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'www.disneyplus.com', 'disneyplus.com'}.contains(link.host) ||
        link.pathSegments.where((part) => part.isNotEmpty).isEmpty) {
      throw ArgumentError('Expected an HTTPS DisneyPlus destination.');
    }
    return DisneyPlus._(link);
  }

  @override
  Uri get fallbackLink => website;
}
