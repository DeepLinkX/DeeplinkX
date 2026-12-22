import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x/src/utils/launcher_util.dart';
import 'package:deeplink_x/testing.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Evolution targets only the requested client', () async {
    final app = Evolution.open();
    final draft = MailDraft(to: ['a+tag@example.org'], subject: 'A & B', body: 'سلام');
    final action = Evolution.compose(draft: draft, allowDesktopArguments: true);
    expect(action.providerId, app.providerId);
    expect(action.androidPackageName, app.androidPackageName);
    expect(action.macosBundleIdentifier, app.macosBundleIdentifier);
    expect(action.customScheme, app.customScheme);
    expect(action.website, app.website);
    expect(app.storeActions, hasLength(0));
    expect(action.androidIntentOptions.package, app.androidPackageName);
    expect(action.androidIntentOptions.data, draft.toUri().toString());
    expect(action.androidIntentOptions.action, 'android.intent.action.SENDTO');
    expect(action.supportedPlatforms, unorderedEquals(<PlatformType>[PlatformType.linux]));
    expect(app.supportedPlatforms, unorderedEquals(<PlatformType>[PlatformType.linux]));
    for (final p in PlatformType.values) {
      final dl = DeeplinkX(launcherUtil: FakeLauncher(p));
      expect(dl.webLink(action), isNull);
      expect((await dl.launchApp(app, fallback: DeeplinkFallback.none)).succeeded, app.supportedPlatforms.contains(p));
      expect((await dl.launchAction(action)).succeeded, action.supportedPlatforms.contains(p));
      expect(dl.preview(action).length, action.supportedPlatforms.contains(p) ? 1 : 0);
      if (app.desktopTargets.containsKey(p)) {
        expect(Evolution.compose(draft: draft).supportedPlatforms, isNot(contains(p)));
        expect(
          Evolution.compose(draft: MailDraft(bcc: ['a@b.c']), allowDesktopArguments: true).supportedPlatforms,
          isNot(contains(p)),
        );
      }
    }
  });
  test('Geary targets only the requested client', () async {
    final app = Geary.open();
    final draft = MailDraft(to: ['a+tag@example.org'], subject: 'A & B', body: 'سلام');
    final action = Geary.compose(draft: draft, allowDesktopArguments: true);
    expect(action.providerId, app.providerId);
    expect(action.androidPackageName, app.androidPackageName);
    expect(action.macosBundleIdentifier, app.macosBundleIdentifier);
    expect(action.customScheme, app.customScheme);
    expect(action.website, app.website);
    expect(app.storeActions, hasLength(0));
    expect(action.androidIntentOptions.package, app.androidPackageName);
    expect(action.androidIntentOptions.data, draft.toUri().toString());
    expect(action.androidIntentOptions.action, 'android.intent.action.SENDTO');
    expect(action.supportedPlatforms, unorderedEquals(<PlatformType>[PlatformType.linux]));
    expect(app.supportedPlatforms, unorderedEquals(<PlatformType>[PlatformType.linux]));
    for (final p in PlatformType.values) {
      final dl = DeeplinkX(launcherUtil: FakeLauncher(p));
      expect(dl.webLink(action), isNull);
      expect((await dl.launchApp(app, fallback: DeeplinkFallback.none)).succeeded, app.supportedPlatforms.contains(p));
      expect((await dl.launchAction(action)).succeeded, action.supportedPlatforms.contains(p));
      expect(dl.preview(action).length, action.supportedPlatforms.contains(p) ? 1 : 0);
      if (app.desktopTargets.containsKey(p)) {
        expect(Geary.compose(draft: draft).supportedPlatforms, isNot(contains(p)));
        expect(
          Geary.compose(draft: MailDraft(bcc: ['a@b.c']), allowDesktopArguments: true).supportedPlatforms,
          isNot(contains(p)),
        );
      }
    }
  });
  test('KMail targets only the requested client', () async {
    final app = KMail.open();
    final draft = MailDraft(to: ['a+tag@example.org'], subject: 'A & B', body: 'سلام');
    final action = KMail.compose(draft: draft, allowDesktopArguments: true);
    expect(action.providerId, app.providerId);
    expect(action.androidPackageName, app.androidPackageName);
    expect(action.macosBundleIdentifier, app.macosBundleIdentifier);
    expect(action.customScheme, app.customScheme);
    expect(action.website, app.website);
    expect(app.storeActions, hasLength(0));
    expect(action.androidIntentOptions.package, app.androidPackageName);
    expect(action.androidIntentOptions.data, draft.toUri().toString());
    expect(action.androidIntentOptions.action, 'android.intent.action.SENDTO');
    expect(action.supportedPlatforms, unorderedEquals(<PlatformType>[PlatformType.linux]));
    expect(app.supportedPlatforms, unorderedEquals(<PlatformType>[PlatformType.linux]));
    for (final p in PlatformType.values) {
      final dl = DeeplinkX(launcherUtil: FakeLauncher(p));
      expect(dl.webLink(action), isNull);
      expect((await dl.launchApp(app, fallback: DeeplinkFallback.none)).succeeded, app.supportedPlatforms.contains(p));
      expect((await dl.launchAction(action)).succeeded, action.supportedPlatforms.contains(p));
      expect(dl.preview(action).length, action.supportedPlatforms.contains(p) ? 1 : 0);
      if (app.desktopTargets.containsKey(p)) {
        expect(KMail.compose(draft: draft).supportedPlatforms, isNot(contains(p)));
        expect(
          KMail.compose(draft: MailDraft(bcc: ['a@b.c']), allowDesktopArguments: true).supportedPlatforms,
          isNot(contains(p)),
        );
      }
    }
  });
  test('ordered compose stops after an accepted handoff', () async {
    final dl = DeeplinkX(launcherUtil: FakeLauncher(PlatformType.linux));
    final a = Evolution.compose(draft: MailDraft(), allowDesktopArguments: true);
    expect((await dl.launchMailComposer([])).succeeded, isFalse);
    expect((await dl.launchMailComposer([a, a]) as DeeplinkLaunchSucceeded).selectedCandidate, same(a));
  });
  test('real adapter refuses mismatched operating system and denied arguments', () async {
    final app = Evolution.open();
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
    expect(await util.launchApp(Evolution.compose(draft: MailDraft(), allowDesktopArguments: true)), isTrue);
    expect(args, [null, Uri.parse('mailto:')]);
    final denied = Evolution.compose(draft: MailDraft());
    expect(await util.launchApp(denied), isFalse);
    expect(await util.isAppInstalled(denied), isFalse);
    await util.isAppInstalled(app);
  });
}
