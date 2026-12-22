import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x/src/utils/launcher_util.dart';
import 'package:deeplink_x/testing.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('TutaMail targets only the requested client', () async {
    final app = TutaMail.open();
    final draft = MailDraft(to: ['a+tag@example.org'], subject: 'A & B', body: 'سلام');
    final action = TutaMail.compose(draft: draft, allowDesktopArguments: true);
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
        expect(TutaMail.compose(draft: draft).supportedPlatforms, isNot(contains(p)));
        expect(
          TutaMail.compose(draft: MailDraft(bcc: ['a@b.c']), allowDesktopArguments: true).supportedPlatforms,
          isNot(contains(p)),
        );
      }
    }
  });
  test('ZohoMail targets only the requested client', () async {
    final app = ZohoMail.open();
    final draft = MailDraft(to: ['a+tag@example.org'], subject: 'A & B', body: 'سلام');
    final action = ZohoMail.compose(draft: draft, allowDesktopArguments: true);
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
        expect(ZohoMail.compose(draft: draft).supportedPlatforms, isNot(contains(p)));
        expect(
          ZohoMail.compose(draft: MailDraft(bcc: ['a@b.c']), allowDesktopArguments: true).supportedPlatforms,
          isNot(contains(p)),
        );
      }
    }
  });
  test('YandexMail targets only the requested client', () async {
    final app = YandexMail.open();
    final draft = MailDraft(to: ['a+tag@example.org'], subject: 'A & B', body: 'سلام');
    final action = YandexMail.compose(draft: draft, allowDesktopArguments: true);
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
        expect(YandexMail.compose(draft: draft).supportedPlatforms, isNot(contains(p)));
        expect(
          YandexMail.compose(draft: MailDraft(bcc: ['a@b.c']), allowDesktopArguments: true).supportedPlatforms,
          isNot(contains(p)),
        );
      }
    }
  });
  test('GmxMail targets only the requested client', () async {
    final app = GmxMail.open();
    final draft = MailDraft(to: ['a+tag@example.org'], subject: 'A & B', body: 'سلام');
    final action = GmxMail.compose(draft: draft, allowDesktopArguments: true);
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
        expect(GmxMail.compose(draft: draft).supportedPlatforms, isNot(contains(p)));
        expect(
          GmxMail.compose(draft: MailDraft(bcc: ['a@b.c']), allowDesktopArguments: true).supportedPlatforms,
          isNot(contains(p)),
        );
      }
    }
  });
  test('WebDeMail targets only the requested client', () async {
    final app = WebDeMail.open();
    final draft = MailDraft(to: ['a+tag@example.org'], subject: 'A & B', body: 'سلام');
    final action = WebDeMail.compose(draft: draft, allowDesktopArguments: true);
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
        expect(WebDeMail.compose(draft: draft).supportedPlatforms, isNot(contains(p)));
        expect(
          WebDeMail.compose(draft: MailDraft(bcc: ['a@b.c']), allowDesktopArguments: true).supportedPlatforms,
          isNot(contains(p)),
        );
      }
    }
  });
  test('ordered compose stops after an accepted handoff', () async {
    final dl = DeeplinkX(launcherUtil: FakeLauncher(PlatformType.android));
    final a = TutaMail.compose(draft: MailDraft(), allowDesktopArguments: true);
    expect((await dl.launchMailComposer([])).succeeded, isFalse);
    expect((await dl.launchMailComposer([a, a]) as DeeplinkLaunchSucceeded).selectedCandidate, same(a));
  });
  test('real adapter refuses mismatched operating system and denied arguments', () async {
    final app = TutaMail.open();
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
    expect(await util.launchApp(TutaMail.compose(draft: MailDraft(), allowDesktopArguments: true)), isTrue);
    expect(args, [null, Uri.parse('mailto:')]);
    final denied = TutaMail.compose(draft: MailDraft());
    expect(await util.launchApp(denied), isFalse);
    expect(await util.isAppInstalled(denied), isFalse);
    await util.isAppInstalled(app);
  });
}
