import 'package:deeplink_x/src/core/core.dart';

/// Eitaa destination. Confirm the installed edition handles the link.
final class Eitaa extends ProviderDestination implements Fallbackable {
  Eitaa._(Uri link)
    : super('eitaa', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'ir.eitaa.messenger');

  /// Opens an existing Eitaa link without creating a share or changing access.
  factory Eitaa.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'eitaa.com'}.contains(link.host) ||
        link.pathSegments.where((part) => part.isNotEmpty).isEmpty) {
      throw ArgumentError('Expected an HTTPS Eitaa destination.');
    }
    return Eitaa._(link);
  }

  @override
  Uri get fallbackLink => website;
}
