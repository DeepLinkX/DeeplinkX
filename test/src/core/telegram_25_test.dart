import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x/testing.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('preserves the Telegram destination', () async {
    final action = Telegram.startBot(username: 'sample_bot', parameter: 'start_1');
    expect(action.appLink.host, 'resolve');
    expect(action.fallbackLink.toString(), 'https://t.me/sample_bot?start=start_1');
    expect(Telegram.startBot(username: 'test_bot').fallbackLink.hasQuery, isFalse);
    expect(
      Telegram.startBot(username: 'test_bot', parameter: 'a' * 64).appLink.queryParameters['start'],
      hasLength(64),
    );
    expect(() => Telegram.startBot(username: 'test_bot', parameter: 'a' * 65), throwsArgumentError);
    expect(() => Telegram.startBot(username: 'bad/name'), throwsArgumentError);
    final dl = DeeplinkX(launcherUtil: FakeLauncher(PlatformType.ios, installed: (_) => false));
    expect(dl.webLink(action), action.fallbackLink);
    expect((await dl.launchAction(action) as DeeplinkLaunchSucceeded).usedFallback, isTrue);
  });
}
