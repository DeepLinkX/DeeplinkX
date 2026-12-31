import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x/testing.dart';
import 'package:flutter_test/flutter_test.dart';

class _Both extends CustomApp implements AppAction, MailApp {
  _Both() : super(website: Uri.https('example.org'), supportedPlatforms: const [PlatformType.android]);
}

void main() {
  test('separates mail openers from named drafts without probing in preview', () async {
    final client = DeeplinkX(launcherUtil: FakeLauncher(PlatformType.android, installed: (_) => false));
    final app = SamsungEmail.open();
    final action = SamsungEmail.compose(draft: MailDraft(to: ['example@example.com']));
    expect(client.previewMailApps([app]), client.preview(app, fallback: DeeplinkFallback.none));
    expect(client.previewMailApps([]), isEmpty);
    expect(() => client.previewMailApps([_Both()]), throwsArgumentError);
    expect(() => client.launchMailApp([_Both()]), throwsArgumentError);
    expect((await client.launchMailApp([app])).succeeded, isFalse);
    expect((await client.launchMailComposer([action])).succeeded, isFalse);
    expect((await client.launchMailComposer([]) as DeeplinkLaunchFailed).reason, DeeplinkFailureReason.noEligibleRoute);
  });
}
