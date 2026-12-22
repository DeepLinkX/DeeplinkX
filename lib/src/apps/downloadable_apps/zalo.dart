import 'package:deeplink_x/src/core/core.dart';

/// Zalo destination. Confirm the installed edition handles the link.
final class Zalo extends ProviderDestination implements Fallbackable {
  Zalo._(Uri link)
    : super('zalo', link, {PlatformType.android: link, PlatformType.ios: link}, androidPackageName: 'com.zing.zalo');

  /// Opens an existing Zalo link without creating a share or changing access.
  factory Zalo.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'zalo.me'}.contains(link.host) ||
        link.pathSegments.where((part) => part.isNotEmpty).isEmpty) {
      throw ArgumentError('Expected an HTTPS Zalo destination.');
    }
    return Zalo._(link);
  }

  @override
  Uri get fallbackLink => website;
}
