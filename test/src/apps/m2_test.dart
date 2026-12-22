import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x/src/utils/launcher_util.dart';
import 'package:deeplink_x/testing.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('YahooMail targets only the requested client', () async {
    final app = YahooMail.open();
    final draft = MailDraft(to: ['a+tag@example.org'], subject: 'A & B', body: 'سلام');
    final action = YahooMail.compose(draft: draft, allowDesktopArguments: true);
    expect(action.providerId, app.providerId);
    expect(action.androidPackageName, app.androidPackageName);
    expect(action.macosBundleIdentifier, app.macosBundleIdentifier);
    expect(action.customScheme, app.customScheme);
    expect(action.website, app.website);
    expect(app.storeActions, hasLength(2));
    expect(action.androidIntentOptions.package, app.androidPackageName);
    expect(action.androidIntentOptions.data, draft.toUri().toString());
    expect(action.androidIntentOptions.action, 'android.intent.action.SENDTO');
    expect(action.supportedPlatforms, unorderedEquals(<PlatformType>[PlatformType.android]));
    expect(app.supportedPlatforms, unorderedEquals(<PlatformType>[PlatformType.android, PlatformType.ios]));
    for (final p in PlatformType.values) {
      final dl = DeeplinkX(launcherUtil: FakeLauncher(p));
      expect(dl.webLink(action), isNull);
      expect((await dl.launchApp(app, fallback: DeeplinkFallback.none)).succeeded, app.supportedPlatforms.contains(p));
      expect((await dl.launchAction(action)).succeeded, action.supportedPlatforms.contains(p));
      expect(dl.preview(action).length, action.supportedPlatforms.contains(p) ? 1 : 0);
      if (app.desktopTargets.containsKey(p)) {
        expect(YahooMail.compose(draft: draft).supportedPlatforms, isNot(contains(p)));
        expect(
          YahooMail.compose(draft: MailDraft(bcc: ['a@b.c']), allowDesktopArguments: true).supportedPlatforms,
          isNot(contains(p)),
        );
      }
    }
  });
  test('Fastmail targets only the requested client', () async {
    final app = Fastmail.open();
    final draft = MailDraft(to: ['a+tag@example.org'], subject: 'A & B', body: 'سلام');
    final action = Fastmail.compose(draft: draft, allowDesktopArguments: true);
    expect(action.providerId, app.providerId);
    expect(action.androidPackageName, app.androidPackageName);
    expect(action.macosBundleIdentifier, app.macosBundleIdentifier);
    expect(action.customScheme, app.customScheme);
    expect(action.website, app.website);
    expect(app.storeActions, hasLength(1));
    expect(action.androidIntentOptions.package, app.androidPackageName);
    expect(action.androidIntentOptions.data, draft.toUri().toString());
    expect(action.androidIntentOptions.action, 'android.intent.action.SENDTO');
    expect(action.supportedPlatforms, unorderedEquals(<PlatformType>[PlatformType.android]));
    expect(app.supportedPlatforms, unorderedEquals(<PlatformType>[PlatformType.android, PlatformType.ios]));
    for (final p in PlatformType.values) {
      final dl = DeeplinkX(launcherUtil: FakeLauncher(p));
      expect(dl.webLink(action), isNull);
      expect((await dl.launchApp(app, fallback: DeeplinkFallback.none)).succeeded, app.supportedPlatforms.contains(p));
      expect((await dl.launchAction(action)).succeeded, action.supportedPlatforms.contains(p));
      expect(dl.preview(action).length, action.supportedPlatforms.contains(p) ? 1 : 0);
      if (app.desktopTargets.containsKey(p)) {
        expect(Fastmail.compose(draft: draft).supportedPlatforms, isNot(contains(p)));
        expect(
          Fastmail.compose(draft: MailDraft(bcc: ['a@b.c']), allowDesktopArguments: true).supportedPlatforms,
          isNot(contains(p)),
        );
      }
    }
  });
  test('Superhuman targets only the requested client', () async {
    final app = Superhuman.open();
    final draft = MailDraft(to: ['a+tag@example.org'], subject: 'A & B', body: 'سلام');
    final action = Superhuman.compose(draft: draft, allowDesktopArguments: true);
    expect(action.providerId, app.providerId);
    expect(action.androidPackageName, app.androidPackageName);
    expect(action.macosBundleIdentifier, app.macosBundleIdentifier);
    expect(action.customScheme, app.customScheme);
    expect(action.website, app.website);
    expect(app.storeActions, hasLength(1));
    expect(action.androidIntentOptions.package, app.androidPackageName);
    expect(action.androidIntentOptions.data, draft.toUri().toString());
    expect(action.androidIntentOptions.action, 'android.intent.action.SENDTO');
    expect(
      action.supportedPlatforms,
      unorderedEquals(<PlatformType>[PlatformType.android, PlatformType.macos, PlatformType.windows]),
    );
    expect(
      app.supportedPlatforms,
      unorderedEquals(<PlatformType>[PlatformType.android, PlatformType.ios, PlatformType.macos, PlatformType.windows]),
    );
    for (final p in PlatformType.values) {
      final dl = DeeplinkX(launcherUtil: FakeLauncher(p));
      expect(dl.webLink(action), isNull);
      expect((await dl.launchApp(app, fallback: DeeplinkFallback.none)).succeeded, app.supportedPlatforms.contains(p));
      expect((await dl.launchAction(action)).succeeded, action.supportedPlatforms.contains(p));
      expect(dl.preview(action).length, action.supportedPlatforms.contains(p) ? 1 : 0);
      if (app.desktopTargets.containsKey(p)) {
        expect(Superhuman.compose(draft: draft).supportedPlatforms, isNot(contains(p)));
        expect(
          Superhuman.compose(draft: MailDraft(bcc: ['a@b.c']), allowDesktopArguments: true).supportedPlatforms,
          isNot(contains(p)),
        );
      }
    }
  });
  test('HeyMail targets only the requested client', () async {
    final app = HeyMail.open();
    final draft = MailDraft(to: ['a+tag@example.org'], subject: 'A & B', body: 'سلام');
    final action = HeyMail.compose(draft: draft, allowDesktopArguments: true);
    expect(action.providerId, app.providerId);
    expect(action.androidPackageName, app.androidPackageName);
    expect(action.macosBundleIdentifier, app.macosBundleIdentifier);
    expect(action.customScheme, app.customScheme);
    expect(action.website, app.website);
    expect(app.storeActions, hasLength(1));
    expect(action.androidIntentOptions.package, app.androidPackageName);
    expect(action.androidIntentOptions.data, draft.toUri().toString());
    expect(action.androidIntentOptions.action, 'android.intent.action.SENDTO');
    expect(
      action.supportedPlatforms,
      unorderedEquals(<PlatformType>[
        PlatformType.android,
        PlatformType.macos,
        PlatformType.windows,
        PlatformType.linux,
      ]),
    );
    expect(
      app.supportedPlatforms,
      unorderedEquals(<PlatformType>[
        PlatformType.android,
        PlatformType.ios,
        PlatformType.macos,
        PlatformType.windows,
        PlatformType.linux,
      ]),
    );
    for (final p in PlatformType.values) {
      final dl = DeeplinkX(launcherUtil: FakeLauncher(p));
      expect(dl.webLink(action), isNull);
      expect((await dl.launchApp(app, fallback: DeeplinkFallback.none)).succeeded, app.supportedPlatforms.contains(p));
      expect((await dl.launchAction(action)).succeeded, action.supportedPlatforms.contains(p));
      expect(dl.preview(action).length, action.supportedPlatforms.contains(p) ? 1 : 0);
      if (app.desktopTargets.containsKey(p)) {
        expect(HeyMail.compose(draft: draft).supportedPlatforms, isNot(contains(p)));
        expect(
          HeyMail.compose(draft: MailDraft(bcc: ['a@b.c']), allowDesktopArguments: true).supportedPlatforms,
          isNot(contains(p)),
        );
      }
    }
  });
  test('ordered compose stops after an accepted handoff', () async {
    final dl = DeeplinkX(launcherUtil: FakeLauncher(PlatformType.android));
    final a = YahooMail.compose(draft: MailDraft(), allowDesktopArguments: true);
    expect((await dl.launchMailComposer([])).succeeded, isFalse);
    expect((await dl.launchMailComposer([a, a]) as DeeplinkLaunchSucceeded).selectedCandidate, same(a));
  });
  test('real adapter refuses mismatched operating system and denied arguments', () async {
    final app = Superhuman.open();
    final p = app.desktopTargets.keys.first;
    final args = <Uri?>[];
    final util = LauncherUtil(
      p,
      mailRunner: (os, path, uri) async {
        args.add(uri);
        return true;
      },
    );
    expect(await util.launchApp(app), isTrue);
    expect(await util.launchApp(Superhuman.compose(draft: MailDraft(), allowDesktopArguments: true)), isTrue);
    expect(args, [null, Uri.parse('mailto:')]);
    final denied = Superhuman.compose(draft: MailDraft());
    expect(await util.launchApp(denied), isFalse);
    expect(await util.isAppInstalled(denied), isFalse);
    await util.isAppInstalled(app);
  });
}
