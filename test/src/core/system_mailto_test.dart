import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x/testing.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('mail draft encodes fields once and rejects header injection', () {
    final input = ['a+tag@example.com', 'b@example.org'];
    final draft = MailDraft(
      to: input,
      cc: ['c@example.com'],
      bcc: ['d@example.com'],
      subject: 'A & B',
      body: 'Hi\nسلام',
    );
    input.clear();
    final uri = draft.toUri();
    expect(uri.toString(), contains('a%2Btag@example.com,b@example.org'));
    expect(uri.toString(), contains('subject=A%20%26%20B'));
    expect(uri.queryParameters['body'], 'Hi\r\nسلام');
    expect(uri.queryParameters['cc'], 'c@example.com');
    expect(uri.queryParameters['bcc'], 'd@example.com');
    expect(MailDraft().toUri().toString(), 'mailto:');
    expect(() => MailDraft(to: ['x@a\nbcc:b@c']), throwsArgumentError);
    expect(() => MailDraft(subject: 'foo\r\nbcc:user@example.com'), throwsArgumentError);
    expect(draft.to.clear, throwsUnsupportedError);
  });
  test('system handler skips package probes and never uses a web fallback', () async {
    final action = SystemMail.compose(draft: MailDraft(to: ['hello@example.com']));
    expect(action.androidPackageName, isNull);
    expect(action.macosBundleIdentifier, isNull);
    expect(action.customScheme, 'mailto');
    expect(action.website, action.uri);
    final dl = DeeplinkX(
      launcherUtil: FakeLauncher(
        PlatformType.android,
        installed: (_) => fail('probe'),
        openIntent: (i) {
          expect(i.action, 'android.intent.action.SENDTO');
          expect(i.data, startsWith('mailto:'));
          expect(i.package, isNull);
          return false;
        },
      ),
    );
    expect(dl.preview(action), [DeeplinkRoute.intent]);
    expect((await dl.launchAction(action)).succeeded, isFalse);
    final ios = DeeplinkX(launcherUtil: FakeLauncher(PlatformType.ios, openUrl: (uri) => uri.scheme == 'mailto'));
    expect((await ios.launchAction(action)).succeeded, isTrue);
    for (final host in PlatformType.values.where((p) => p != PlatformType.android)) {
      final requests = <Uri>[];
      final client = DeeplinkX(
        launcherUtil: FakeLauncher(
          host,
          installed: (_) => fail('System handlers require no provider lookup'),
          openIntent: (_) => fail('Android only'),
          openUrl: (uri) {
            requests.add(uri);
            return false;
          },
        ),
      );
      expect(client.preview(action), [DeeplinkRoute.appLink]);
      expect(requests, isEmpty);
      final result = await client.launchAction(action);
      expect(requests, [action.uri]);
      expect((result as DeeplinkLaunchFailed).reason, DeeplinkFailureReason.launchRejected);
      final accepted = DeeplinkX(launcherUtil: FakeLauncher(host, openUrl: (uri) => uri == action.uri));
      expect((await accepted.launchAction(action)).succeeded, isTrue);
    }
  });
}
