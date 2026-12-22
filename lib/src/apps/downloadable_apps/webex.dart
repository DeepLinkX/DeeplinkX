import 'package:deeplink_x/src/core/core.dart';

/// Webex destination. Confirm the installed edition handles the link.
final class Webex extends ProviderDestination implements Fallbackable {
  Webex._(Uri link)
    : super('webex', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.cisco.webex.meetings');

  /// Opens an existing Webex link without creating a share or changing access.
  factory Webex.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !(link.host == 'webex.com' || link.host.endsWith('.webex.com')) ||
        !RegExp(r'^/(meet|join|[a-zA-Z0-9-]+/j\.php|[a-zA-Z0-9-]+/join).*').hasMatch(link.path)) {
      throw ArgumentError('Expected an HTTPS Webex destination.');
    }
    return Webex._(link);
  }

  @override
  Uri get fallbackLink => website;
}
