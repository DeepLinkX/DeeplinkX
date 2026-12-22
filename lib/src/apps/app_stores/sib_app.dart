import 'package:deeplink_x/src/core/core.dart';

/// SibApp destination. Confirm the installed edition handles the link.
final class SibApp extends ProviderDestination implements Fallbackable, StoreOpenAppPageAction {
  SibApp._(Uri link) : super('sib_app', link, {PlatformType.ios: link});

  /// Opens an existing SibApp link without creating a share or changing access.
  factory SibApp.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'sibapp.com', 'www.sibapp.com'}.contains(link.host) ||
        link.pathSegments.where((part) => part.isNotEmpty).isEmpty) {
      throw ArgumentError('Expected an HTTPS SibApp destination.');
    }
    return SibApp._(link);
  }

  @override
  Uri get fallbackLink => website;
  @override
  PlatformType get platform => PlatformType.ios;
}
