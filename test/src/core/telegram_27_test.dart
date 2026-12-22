import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x/testing.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('preserves the Telegram destination', () async {
    final action = Telegram.shareUrl(url: Uri.parse('https://example.com/?a=1&b=2#frag'), text: 'Hi & سلام');
    expect(action, isA<ShareAction>());
    expect(action.appLink.host, 'msg_url');
    expect(action.fallbackLink.path, '/share/url');
    expect(action.appLink.queryParameters, action.fallbackLink.queryParameters);
    expect(action.fallbackLink.queryParameters['url'], 'https://example.com/?a=1&b=2#frag');
    expect(action.appLink.queryParameters['text'], 'Hi & سلام');
    expect(
      Telegram.shareUrl(url: Uri.parse('https://example.com')).appLink.queryParameters.containsKey('text'),
      isFalse,
    );
    expect(() => Telegram.shareUrl(url: Uri.parse('file:///abc')), throwsArgumentError);
    final dl = DeeplinkX(launcherUtil: FakeLauncher(PlatformType.ios, installed: (_) => false));
    expect(dl.webLink(action), action.fallbackLink);
    expect((await dl.launchAction(action) as DeeplinkLaunchSucceeded).usedFallback, isTrue);
  });
}
