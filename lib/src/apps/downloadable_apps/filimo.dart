import 'package:deeplink_x/src/core/core.dart';

/// Filimo destination. Confirm the installed edition handles the link.
final class Filimo extends ProviderDestination implements Fallbackable {
  Filimo._(Uri link)
    : super('filimo', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.aparat.filimo');

  /// Opens an existing Filimo link without creating a share or changing access.
  factory Filimo.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'www.filimo.com', 'filimo.com'}.contains(link.host) ||
        link.pathSegments.where((part) => part.isNotEmpty).isEmpty) {
      throw ArgumentError('Expected an HTTPS Filimo destination.');
    }
    return Filimo._(link);
  }

  @override
  Uri get fallbackLink => website;
}
