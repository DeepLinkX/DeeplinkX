import 'package:deeplink_x/src/core/core.dart';

/// KakaoTalk destination. Uses the target platform’s registered handler.
final class KakaoTalk extends ProviderDestination implements Fallbackable {
  KakaoTalk._(Uri link)
    : super('kakao_talk', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.kakao.talk');

  /// Builds the chat destination for KakaoTalk.
  factory KakaoTalk.openChat({required String account}) {
    if (!RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(account)) {
      throw ArgumentError('Invalid KakaoTalk destination.');
    }
    return KakaoTalk._(Uri.parse('https://pf.kakao.com/$account/chat'));
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('kakao_talk', appleId: '362057947', playListing: true);

  @override
  Uri get fallbackLink => website;
}
