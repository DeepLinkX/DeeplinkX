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
  test('opens Gmail and routes the action', () async {
    final app = Gmail.open();
    expect(app.providerId, 'gmail');
    expect(app.storeActions.first.platform, PlatformType.android);
    expect(app.androidPackageName, 'com.google.android.gm');
    expect(app.macosBundleIdentifier, isNull);
    expect(app.customScheme, 'googlegmail');
    expect(app.supportedPlatforms, containsAll([PlatformType.android, PlatformType.ios]));
    final apple = app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single;
    expect(apple.appId, '422689480');
    for (final platform in PlatformType.values) {
      final client = DeeplinkX(launcherUtil: FakeLauncher(platform));
      final native = platform == PlatformType.android || platform == PlatformType.ios;
      expect(client.preview(app), [if (native) DeeplinkRoute.app, DeeplinkRoute.web]);
      final result = await client.launchApp(app) as DeeplinkLaunchSucceeded;
      expect(result.usedFallback, !native);
    }
    expect(DeeplinkX(platformType: PlatformType.ios).preview(app, fallback: DeeplinkFallback.storeOnly), [
      DeeplinkRoute.app,
      DeeplinkRoute.store,
    ]);
    expect(app.website.toString(), 'https://mail.google.com/');
    final action = Gmail.compose(
      draft: MailDraft(to: ['support@example.com'], subject: 'A & B'),
    );
    final dl = DeeplinkX(launcherUtil: FakeLauncher(PlatformType.android));
    expect((await dl.launchAction(action)).succeeded, isTrue);
    final intent = action.androidIntentOptions;
    expect(intent.package, 'com.google.android.gm');
    expect(action.appLink!.toString(), 'googlegmail:///co?to=support%40example.com&subject=A%20%26%20B');
    expect(Gmail.compose(draft: MailDraft()).appLink.toString(), 'googlegmail:///co');
    expect(Gmail.compose(draft: MailDraft(to: ['a@b', 'b@c'])).appLink, isNull);
    expect(Gmail.compose(draft: MailDraft(bcc: ['a@b'])).appLink, isNull);
    expect(Gmail.compose(draft: MailDraft(cc: ['a@b'])).appLink, isNull);
    expect(Gmail.compose(draft: MailDraft(body: 'A + سلام')).appLink!.queryParameters['body'], 'A + سلام');
    expect(intent.data, 'mailto:support@example.com?subject=A%20%26%20B');
    final fail = DeeplinkX(launcherUtil: FakeLauncher(PlatformType.android, openIntent: (_) => false));
    expect((await fail.launchAction(action)).succeeded, isFalse);
  });

  test('iOS only attempts a representable draft and preserves its provider', () async {
    final blank = Gmail.compose(draft: MailDraft());
    final opened = <Uri>[];
    final ios = DeeplinkX(
      launcherUtil: FakeLauncher(
        PlatformType.ios,
        openUrl: (uri) {
          opened.add(uri);
          return true;
        },
      ),
    );
    expect((await ios.launchAction(blank)).succeeded, isTrue);
    expect(opened.single.toString(), 'googlegmail:///co');
    final missing = DeeplinkX(launcherUtil: FakeLauncher(PlatformType.ios, installed: (_) => false));
    expect((await missing.launchAction(blank)).succeeded, isFalse);
  });
  test('web requires consent, a web policy and a complete URL on every host', () async {
    final draft = MailDraft(
      to: ['a+tag@example.org', 'b@example.org'],
      cc: ['c@example.org'],
      bcc: ['d@example.org'],
      subject: 'Hello & سلام',
      body: 'Line 1\n+ #2%',
    );
    final privateDraft = Gmail.compose(draft: draft);
    final shared = Gmail.compose(draft: draft, allowWebFallback: true);
    final link = DeeplinkX().webLink(shared)!;
    expect(link.host, 'mail.google.com');
    expect(link.path, '/mail/');
    expect(link.queryParameters, containsPair('to', 'a+tag@example.org,b@example.org'));
    expect(link.queryParameters['cc'], 'c@example.org');
    expect(link.queryParameters['bcc'], 'd@example.org');
    expect(link.queryParameters['su'], 'Hello & سلام');
    expect(link.queryParameters['body'], 'Line 1\n+ #2%');
    expect(DeeplinkX().webLink(privateDraft), isNull);
    for (final host in PlatformType.values) {
      final seen = <Uri>[];
      final client = DeeplinkX(
        launcherUtil: FakeLauncher(
          host,
          installed: (_) => false,
          openUrl: (uri) {
            seen.add(uri);
            return true;
          },
        ),
      );
      expect((await client.launchAction(privateDraft)).succeeded, isFalse);
      expect((await client.launchAction(shared, fallback: DeeplinkFallback.none)).succeeded, isFalse);
      expect(seen, isEmpty);
      expect((await client.launchAction(shared) as DeeplinkLaunchSucceeded).route, DeeplinkRoute.web);
      expect(seen, [link]);
    }
  });
}
