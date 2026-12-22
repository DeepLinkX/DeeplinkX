import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x/testing.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  for (final host in [PlatformType.macos, PlatformType.windows, PlatformType.linux, PlatformType.web]) {
    test('ordered share skips unsupported mobile actions on $host', () async {
      final first = Threads.createPost(text: 'Hello');
      final second = WhatsApp.shareText(text: 'Hello');
      final opened = <Uri>[];
      final client = DeeplinkX(
        launcherUtil: FakeLauncher(
          host,
          openUrl: (uri) {
            opened.add(uri);
            return true;
          },
        ),
      );
      final result = await client.launchShareAction([first, second]);
      if (host == PlatformType.macos || host == PlatformType.windows) {
        expect((result as DeeplinkLaunchSucceeded).selectedCandidate, same(second));
        expect(opened.single.scheme, 'whatsapp');
      } else {
        expect(result.succeeded, isFalse);
        expect(opened, isEmpty);
      }
    });
  }

  test('tries all native share actions before web fallback and redacts user data', () async {
    final first = WhatsApp.shareText(text: 'sensitive');
    final second = Threads.createPost(text: 'sensitive');
    final events = <DeeplinkObservation>[];
    final dl = DeeplinkX(
      launcherUtil: FakeLauncher(
        PlatformType.android,
        openUrl: (uri) => uri.scheme == 'https',
        openIntent: (_) => false,
      ),
    );
    expect((await dl.launchShareAction([])).succeeded, isFalse);
    expect((await dl.launchShareAction([first, second])).succeeded, isFalse);
    final result = await dl.launchShareAction(
      [first, second],
      fallback: DeeplinkFallback.webOnly,
      onAttempt: events.add,
    ) as DeeplinkLaunchSucceeded;
    expect(result.selectedCandidate, same(first));
    expect(result.usedFallback, isTrue);
    expect(events.map((e) => e.route), [DeeplinkRoute.appLink, DeeplinkRoute.intent, DeeplinkRoute.web]);
    expect(events.toString(), isNot(contains('sensitive')));
  });
}
