import 'package:deeplink_x/src/core/core.dart';

/// KakaoTalk destination. Uses the target platform’s registered handler.
final class KakaoTalk extends ProviderDestination implements Fallbackable {
  KakaoTalk._(Uri link)
    : super('kakao_talk', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.kakao.talk');

  /// Opens an existing KakaoTalk link without creating a share or changing access.
  factory KakaoTalk.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'pf.kakao.com', 'open.kakao.com'}.contains(link.host) ||
        link.pathSegments.where((part) => part.isNotEmpty).isEmpty) {
      throw ArgumentError('Expected an HTTPS KakaoTalk destination.');
    }
    return KakaoTalk._(link);
  }

  @override
  Uri get fallbackLink => website;
}
