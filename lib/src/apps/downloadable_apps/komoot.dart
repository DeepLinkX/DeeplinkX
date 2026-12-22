import 'package:deeplink_x/src/core/core.dart';

/// Komoot destination. Confirm the installed edition handles the link.
final class Komoot extends ProviderDestination implements Fallbackable {
  Komoot._(Uri link)
    : super('komoot', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'de.komoot.android');

  /// Opens an existing Komoot link without creating a share or changing access.
  factory Komoot.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'www.komoot.com', 'komoot.com', 'www.komoot.de', 'komoot.de'}.contains(link.host) ||
        !RegExp('^/(tour|collection|highlight)/[^/]+').hasMatch(link.path)) {
      throw ArgumentError('Expected an HTTPS Komoot destination.');
    }
    return Komoot._(link);
  }

  @override
  Uri get fallbackLink => website;
}
