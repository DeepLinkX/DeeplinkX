import 'package:deeplink_x/src/core/core.dart';

/// RedditShare destination. Confirm the installed edition handles the link.
final class RedditShare extends ProviderDestination implements Fallbackable {
  RedditShare._(Uri link)
    : super('reddit_share', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.reddit.frontpage');

  /// Prepares a link in the selected composer.
  factory RedditShare.shareUrl({required Uri url}) {
    if (!url.isScheme('https') || url.host.isEmpty || url.userInfo.isNotEmpty) {
      throw ArgumentError('Expected an HTTPS link');
    }
    return RedditShare._(Uri.https('www.reddit.com', '/submit', {'url': url.toString()}));
  }

  @override
  Uri get fallbackLink => website;
}
