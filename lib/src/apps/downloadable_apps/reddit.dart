import 'package:deeplink_x/src/core/core.dart';

/// Reddit destination. Uses the target platform’s registered handler.
final class Reddit extends ProviderDestination implements Fallbackable, ShareAction {
  Reddit._(Uri link)
    : super('reddit', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.reddit.frontpage');

  /// Prepares a link in the selected composer.
  factory Reddit.shareUrl({required Uri url}) {
    if (!url.isScheme('https') || url.host.isEmpty || url.userInfo.isNotEmpty) {
      throw ArgumentError('Expected an HTTPS link');
    }
    return Reddit._(Uri.https('www.reddit.com', '/submit', {'url': url.toString()}));
  }

  @override
  Uri get fallbackLink => website;
}
