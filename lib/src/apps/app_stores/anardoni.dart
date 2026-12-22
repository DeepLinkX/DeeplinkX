import 'package:deeplink_x/src/core/core.dart';

/// Anardoni destination. Confirm the installed edition handles the link.
final class Anardoni extends ProviderDestination implements Fallbackable, StoreOpenAppPageAction {
  Anardoni._(Uri link) : super('anardoni', link, {PlatformType.ios: link});

  /// Opens an existing Anardoni link without creating a share or changing access.
  factory Anardoni.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'anardoni.com', 'www.anardoni.com'}.contains(link.host) ||
        link.pathSegments.where((part) => part.isNotEmpty).isEmpty) {
      throw ArgumentError('Expected an HTTPS Anardoni destination.');
    }
    return Anardoni._(link);
  }

  @override
  Uri get fallbackLink => website;
  @override
  PlatformType get platform => PlatformType.ios;
}
