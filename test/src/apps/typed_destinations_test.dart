import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('typed actions retain destination identity and reject malformed fields', () {
    expect(Zalo.openProfile(username: 'example').website, Uri.parse('https://zalo.me/example'));
    expect(() => Zalo.openProfile(username: '../bad'), throwsArgumentError);
    expect(WeChat.openArticle(articleId: 'example').website, Uri.parse('https://mp.weixin.qq.com/s/example'));
    expect(() => WeChat.openArticle(articleId: '../bad'), throwsArgumentError);
    expect(KakaoTalk.openChat(account: '_example').website, Uri.parse('https://pf.kakao.com/_example/chat'));
    expect(() => KakaoTalk.openChat(account: '../bad'), throwsArgumentError);
  });
}
