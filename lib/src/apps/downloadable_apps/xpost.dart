import 'package:deeplink_x/src/core/core.dart';

/// XPost destination. Confirm the installed edition handles the link.
final class XPost extends ProviderDestination implements Fallbackable {
  XPost._(Uri link)
    : super('xpost', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.twitter.android');

  /// Prepares a link in the selected composer.
  factory XPost.shareUrl({required Uri url}) {
    if (!url.isScheme('https') || url.host.isEmpty || url.userInfo.isNotEmpty) {
      throw ArgumentError('Expected an HTTPS link');
    }
    return XPost._(Uri.https('twitter.com', '/intent/tweet', {'url': url.toString()}));
  }

  @override
  Uri get fallbackLink => website;
}
