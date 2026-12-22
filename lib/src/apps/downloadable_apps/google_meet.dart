import 'package:deeplink_x/src/core/core.dart';

/// GoogleMeet destination. Confirm the installed edition handles the link.
final class GoogleMeet extends ProviderDestination implements Fallbackable {
  GoogleMeet._(Uri link)
    : super('google_meet', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.google.android.apps.tachyon');

  /// Opens an existing GoogleMeet link without creating a share or changing access.
  factory GoogleMeet.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'meet.google.com'}.contains(link.host) ||
        !RegExp(r'^/[a-z]{3}-[a-z]{4}-[a-z]{3}/?$').hasMatch(link.path)) {
      throw ArgumentError('Expected an HTTPS GoogleMeet destination.');
    }
    return GoogleMeet._(link);
  }

  @override
  Uri get fallbackLink => website;
}
