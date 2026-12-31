import 'package:deeplink_x/src/core/core.dart';

/// WeChat destination. Uses the target platform’s registered handler.
final class WeChat extends ProviderDestination implements Fallbackable {
  WeChat._(Uri link)
    : super('we_chat', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.tencent.mm');

  /// Builds the article destination for WeChat.
  factory WeChat.openArticle({required String articleId}) {
    if (!RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(articleId)) {
      throw ArgumentError('Invalid WeChat destination.');
    }
    return WeChat._(Uri.parse('https://mp.weixin.qq.com/s/$articleId'));
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('we_chat', appleId: '414478124', playListing: true);

  @override
  Uri get fallbackLink => website;
}
