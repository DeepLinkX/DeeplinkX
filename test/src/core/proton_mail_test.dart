import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x/testing.dart';
import 'package:deeplink_x_platform_interface/deeplink_x_platform_interface.dart';
import 'package:flutter_test/flutter_test.dart';

class _Desktop extends LauncherUtilPlatformFallback {
  final calls = <String>[];
  bool available = true;
  bool accepts = true;
  Uri? captured;
  @override
  Future<bool> isAppInstalledByPackageName(String packageName) async {
    calls.add('probe:$packageName');
    return available;
  }

  @override
  Future<bool> launchAppByPackageName(String packageName) async {
    calls.add('open:$packageName');
    return accepts;
  }

  @override
  Future<bool> launchNativeUrl(Uri uri, {String? packageName}) async {
    calls.add('compose:$packageName');
    captured = uri;
    return accepts;
  }

  @override
  Future<bool> launchUrl(Uri uri) async => fail('unintended generic handler');
}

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
  test('opens Proton Mail and routes the action', () async {
    final app = ProtonMail.open();
    expect(app.providerId, 'proton_mail');
    expect(app.storeActions.first.platform, PlatformType.android);
    expect(app.androidPackageName, 'ch.protonmail.android');
    expect(app.macosBundleIdentifier, 'ch.protonmail.desktop');
    expect(app.customScheme, 'protonmail');
    expect(app.supportedPlatforms, containsAll([PlatformType.android, PlatformType.ios]));
    final apple = app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single;
    expect(apple.appId, '979659905');
    for (final platform in PlatformType.values) {
      final client = DeeplinkX(launcherUtil: FakeLauncher(platform));
      final native = const [
        PlatformType.android,
        PlatformType.ios,
        PlatformType.macos,
        PlatformType.windows,
        PlatformType.linux,
      ].contains(platform);
      expect(client.preview(app), [if (native) DeeplinkRoute.app, DeeplinkRoute.web]);
      final result = await client.launchApp(app) as DeeplinkLaunchSucceeded;
      expect(result.usedFallback, !native);
    }
    expect(DeeplinkX(platformType: PlatformType.ios).preview(app, fallback: DeeplinkFallback.storeOnly), [
      DeeplinkRoute.app,
      DeeplinkRoute.store,
    ]);
    expect(app.website.toString(), 'https://mail.proton.me/');
    final action = ProtonMail.compose(
      draft: MailDraft(to: ['support@example.com'], subject: 'A & B'),
    );
    final dl = DeeplinkX(launcherUtil: FakeLauncher(PlatformType.android));
    expect((await dl.launchAction(action)).succeeded, isTrue);
    final intent = action.androidIntentOptions;
    expect(intent.package, 'ch.protonmail.android');
    expect(action.appLink, isNull);
    for (final draft in [
      MailDraft(subject: 'Hello'),
      MailDraft(body: 'Hello'),
      MailDraft(cc: ['a@b']),
      MailDraft(bcc: ['a@b']),
    ]) {
      expect(ProtonMail.compose(draft: draft).appLink, isNull);
    }
    expect(intent.data, 'mailto:support@example.com?subject=A%20%26%20B');
    final fail = DeeplinkX(launcherUtil: FakeLauncher(PlatformType.android, openIntent: (_) => false));
    expect((await fail.launchAction(action)).succeeded, isFalse);
  });

  test('iOS only attempts a representable draft and preserves its provider', () async {
    final blank = ProtonMail.compose(draft: MailDraft());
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
    expect(opened.single.toString(), 'protonmail://composer');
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
    final privateDraft = ProtonMail.compose(draft: draft);
    final shared = ProtonMail.compose(draft: draft, allowWebFallback: true);
    final link = DeeplinkX().webLink(shared)!;
    expect(link.host, 'mail.proton.me');
    expect(link.path, '/inbox/');
    expect(Uri.decodeComponent(link.fragment.substring('mailto='.length)), draft.toUri().toString());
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
  test('desktop discovery, open and compose target the exact installed client', () async {
    final original = LauncherUtilPlatform.instance;
    addTearDown(() => LauncherUtilPlatform.instance = original);
    final app = ProtonMail.open();
    final draft = MailDraft(
      to: ['a+tag@example.org', 'b@example.org'],
      cc: ['c@example.org'],
      bcc: ['d@example.org'],
      subject: 'A & سلام',
      body: 'One\nTwo',
    );
    final action = ProtonMail.compose(draft: draft);
    for (final entry in const <PlatformType, String>{
      PlatformType.macos: 'ch.protonmail.desktop',
      PlatformType.windows: 'proton_mail',
      PlatformType.linux: 'proton-mail.desktop',
    }.entries) {
      final host = _Desktop();
      LauncherUtilPlatform.instance = host;
      final client = DeeplinkX(platformType: entry.key);
      final id = entry.value;
      expect(client.preview(action), [DeeplinkRoute.appLink]);
      expect(host.calls, isEmpty);
      expect(await client.filterInstalledApps([app]), [app]);
      expect((await client.launchApp(app) as DeeplinkLaunchSucceeded).route, DeeplinkRoute.app);
      final result = await client.launchAction(action) as DeeplinkLaunchSucceeded;
      expect(result.usedFallback, isFalse);
      expect(result.route, DeeplinkRoute.appLink);
      expect(result.selectedCandidate, same(action));
      expect(host.captured, draft.toUri());
      expect(host.calls, ['probe:$id', 'probe:$id', 'open:$id', 'probe:$id', 'compose:$id']);
      host.calls.clear();
      host.accepts = false;
      expect((await client.launchAction(action) as DeeplinkLaunchFailed).reason, DeeplinkFailureReason.launchRejected);
      expect(host.calls, ['probe:$id', 'compose:$id']);
      host.calls.clear();
      host.available = false;
      expect((await client.launchAction(action) as DeeplinkLaunchFailed).reason, DeeplinkFailureReason.noEligibleRoute);
      expect(host.calls, ['probe:$id']);
    }
  });
}
