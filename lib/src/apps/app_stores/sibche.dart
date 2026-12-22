import 'package:deeplink_x/src/core/core.dart';

/// Sibche destination. Confirm the installed edition handles the link.
final class Sibche extends ProviderDestination implements Fallbackable, StoreOpenAppPageAction {
  Sibche._(Uri link) : super('sibche', link, {PlatformType.ios: link});

  /// Opens an existing Sibche link without creating a share or changing access.
  factory Sibche.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'sibche.com', 'www.sibche.com'}.contains(link.host) ||
        link.pathSegments.where((part) => part.isNotEmpty).isEmpty) {
      throw ArgumentError('Expected an HTTPS Sibche destination.');
    }
    return Sibche._(link);
  }

  @override
  Uri get fallbackLink => website;
  @override
  PlatformType get platform => PlatformType.ios;
}
