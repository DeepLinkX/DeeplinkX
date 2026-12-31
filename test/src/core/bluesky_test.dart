import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x/testing.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('opens Bluesky and routes the action', () async {
    final app = Bluesky.open();
    expect(app.providerId, 'bluesky');
    expect(app.storeActions.first.platform, PlatformType.android);
    expect(app.androidPackageName, 'xyz.blueskyweb.app');
    expect(app.macosBundleIdentifier, isNull);
    expect(app.customScheme, 'bluesky');
    expect(app.website.toString(), 'https://bsky.app/');
    expect(() => Bluesky.createPost(text: ' '), throwsArgumentError);
    final action = Bluesky.createPost(text: 'Hi & سلام');
    expect(action, isA<ShareAction>());
    final dl = DeeplinkX(launcherUtil: FakeLauncher(PlatformType.android));
    expect((await dl.launchAction(action)).succeeded, isTrue);
    expect(action.appLink.queryParameters['text'], 'Hi & سلام');
    expect(action.fallbackLink.queryParameters, action.appLink.queryParameters);
    expect(action.fallbackLink.path, '/intent/compose');
  });
}
