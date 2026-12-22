import 'package:deeplink_x/src/core/core.dart';

/// FacebookShare destination. Uses the target platform’s registered handler.
final class FacebookShare extends ProviderDestination implements Fallbackable {
  FacebookShare._(Uri link)
    : super('facebook_share', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.facebook.katana');

  /// Prepares a link in the selected composer.
  factory FacebookShare.shareUrl({required Uri url}) {
    if (!url.isScheme('https') || url.host.isEmpty || url.userInfo.isNotEmpty) {
      throw ArgumentError('Expected an HTTPS link');
    }
    return FacebookShare._(Uri.https('www.facebook.com', '/sharer/sharer.php', {'u': url.toString()}));
  }

  @override
  Uri get fallbackLink => website;
}
