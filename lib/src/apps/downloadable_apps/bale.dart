import 'package:deeplink_x/src/core/core.dart';

/// Bale destination. Confirm the installed edition handles the link.
final class Bale extends ProviderDestination implements Fallbackable {
  Bale._(Uri link)
    : super('bale', link, {PlatformType.android: link, PlatformType.ios: link}, androidPackageName: 'ir.nasim');

  /// Opens an existing Bale link without creating a share or changing access.
  factory Bale.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'ble.ir', 'bale.ai'}.contains(link.host) ||
        link.pathSegments.where((part) => part.isNotEmpty).isEmpty) {
      throw ArgumentError('Expected an HTTPS Bale destination.');
    }
    return Bale._(link);
  }

  @override
  Uri get fallbackLink => website;
}
