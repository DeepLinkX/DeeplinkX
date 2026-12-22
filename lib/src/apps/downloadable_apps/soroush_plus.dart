import 'package:deeplink_x/src/core/core.dart';

/// SoroushPlus destination. Confirm the installed edition handles the link.
final class SoroushPlus extends ProviderDestination implements Fallbackable {
  SoroushPlus._(Uri link)
    : super('soroush_plus', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.splus.user');

  /// Opens an existing SoroushPlus link without creating a share or changing access.
  factory SoroushPlus.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'splus.ir'}.contains(link.host) ||
        link.pathSegments.where((part) => part.isNotEmpty).isEmpty) {
      throw ArgumentError('Expected an HTTPS SoroushPlus destination.');
    }
    return SoroushPlus._(link);
  }

  @override
  Uri get fallbackLink => website;
}
