import 'package:deeplink_x/src/core/core.dart';

/// Lemon8 destination. Confirm the installed edition handles the link.
final class Lemon8 extends ProviderDestination implements Fallbackable {
  Lemon8._(Uri link)
    : super('lemon8', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.bd.nproject');

  /// Opens an existing Lemon8 link without creating a share or changing access.
  factory Lemon8.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'www.lemon8-app.com', 'lemon8-app.com'}.contains(link.host) ||
        link.pathSegments.where((part) => part.isNotEmpty).isEmpty) {
      throw ArgumentError('Expected an HTTPS Lemon8 destination.');
    }
    return Lemon8._(link);
  }

  @override
  Uri get fallbackLink => website;
}
