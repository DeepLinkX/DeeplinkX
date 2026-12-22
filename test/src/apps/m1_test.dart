import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x/src/utils/launcher_util.dart';
import 'package:deeplink_x/testing.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('AppleMail targets only the requested client', () async {
    final app = AppleMail.open();
    final draft = MailDraft(to: ['a+tag@example.org'], subject: 'A & B', body: 'سلام');
    final action = AppleMail.compose(draft: draft, allowDesktopArguments: true);
    expect(action.providerId, app.providerId);
    expect(action.androidPackageName, app.androidPackageName);
    expect(action.macosBundleIdentifier, app.macosBundleIdentifier);
    expect(action.customScheme, app.customScheme);
    expect(action.website, app.website);
    expect(app.storeActions, hasLength(1));
    expect(action.androidIntentOptions.package, app.androidPackageName);
    expect(action.androidIntentOptions.data, draft.toUri().toString());
    expect(action.androidIntentOptions.action, 'android.intent.action.SENDTO');
    expect(action.supportedPlatforms, unorderedEquals(<PlatformType>[PlatformType.macos]));
    expect(app.supportedPlatforms, unorderedEquals(<PlatformType>[PlatformType.ios, PlatformType.macos]));
    for (final p in PlatformType.values) {
      final dl = DeeplinkX(launcherUtil: FakeLauncher(p));
      expect(dl.webLink(action), isNull);
      expect((await dl.launchApp(app, fallback: DeeplinkFallback.none)).succeeded, app.supportedPlatforms.contains(p));
      expect((await dl.launchAction(action)).succeeded, action.supportedPlatforms.contains(p));
      expect(dl.preview(action).length, action.supportedPlatforms.contains(p) ? 1 : 0);
      if (app.desktopTargets.containsKey(p)) {
        expect(AppleMail.compose(draft: draft).supportedPlatforms, isNot(contains(p)));
        expect(
          AppleMail.compose(draft: MailDraft(bcc: ['a@b.c']), allowDesktopArguments: true).supportedPlatforms,
          isNot(contains(p)),
        );
      }
    }
  });
  test('Spark targets only the requested client', () async {
    final app = Spark.open();
    final draft = MailDraft(to: ['a+tag@example.org'], subject: 'A & B', body: 'سلام');
    final action = Spark.compose(draft: draft, allowDesktopArguments: true);
    expect(action.providerId, app.providerId);
    expect(action.androidPackageName, app.androidPackageName);
    expect(action.macosBundleIdentifier, app.macosBundleIdentifier);
    expect(action.customScheme, app.customScheme);
    expect(action.website, app.website);
    expect(app.storeActions, hasLength(2));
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
        expect(Spark.compose(draft: draft).supportedPlatforms, isNot(contains(p)));
        expect(
          Spark.compose(draft: MailDraft(bcc: ['a@b.c']), allowDesktopArguments: true).supportedPlatforms,
          isNot(contains(p)),
        );
      }
    }
  });
  test('Airmail targets only the requested client', () async {
    final app = Airmail.open();
    final draft = MailDraft(to: ['a+tag@example.org'], subject: 'A & B', body: 'سلام');
    final action = Airmail.compose(draft: draft, allowDesktopArguments: true);
    expect(action.providerId, app.providerId);
    expect(action.androidPackageName, app.androidPackageName);
    expect(action.macosBundleIdentifier, app.macosBundleIdentifier);
    expect(action.customScheme, app.customScheme);
    expect(action.website, app.website);
    expect(app.storeActions, hasLength(1));
    expect(action.androidIntentOptions.package, app.androidPackageName);
    expect(action.androidIntentOptions.data, draft.toUri().toString());
    expect(action.androidIntentOptions.action, 'android.intent.action.SENDTO');
    expect(action.supportedPlatforms, unorderedEquals(<PlatformType>[PlatformType.ios, PlatformType.macos]));
    expect(app.supportedPlatforms, unorderedEquals(<PlatformType>[PlatformType.ios, PlatformType.macos]));
    for (final p in PlatformType.values) {
      final dl = DeeplinkX(launcherUtil: FakeLauncher(p));
      expect(dl.webLink(action), isNull);
      expect((await dl.launchApp(app, fallback: DeeplinkFallback.none)).succeeded, app.supportedPlatforms.contains(p));
      expect((await dl.launchAction(action)).succeeded, action.supportedPlatforms.contains(p));
      expect(dl.preview(action).length, action.supportedPlatforms.contains(p) ? 1 : 0);
      if (app.desktopTargets.containsKey(p)) {
        expect(Airmail.compose(draft: draft).supportedPlatforms, isNot(contains(p)));
        expect(
          Airmail.compose(draft: MailDraft(bcc: ['a@b.c']), allowDesktopArguments: true).supportedPlatforms,
          isNot(contains(p)),
        );
      }
    }
  });
  test('Airmail fields survive and unsupported recipients are refused', () {
    expect(Airmail.compose(draft: MailDraft()).appLink.toString(), 'airmail://compose');
    expect(Airmail.compose(draft: MailDraft(to: ['a@b.c', 'b@b.c'])).appLink, isNull);
    final action = Airmail.compose(
      draft: MailDraft(cc: ['a@b.c'], bcc: ['c@d.e'], subject: 'A+B', body: 'Hi & Bye'),
    );
    expect(action.appLink!.queryParameters, {'cc': 'a@b.c', 'bcc': 'c@d.e', 'subject': 'A+B', 'plainBody': 'Hi & Bye'});
  });
  test('ordered compose stops after an accepted handoff', () async {
    final dl = DeeplinkX(launcherUtil: FakeLauncher(PlatformType.macos));
    final a = AppleMail.compose(draft: MailDraft(), allowDesktopArguments: true);
    expect((await dl.launchMailComposer([])).succeeded, isFalse);
    expect((await dl.launchMailComposer([a, a]) as DeeplinkLaunchSucceeded).selectedCandidate, same(a));
  });
  test('real adapter refuses mismatched operating system and denied arguments', () async {
    final app = AppleMail.open();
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
    expect(await util.launchApp(AppleMail.compose(draft: MailDraft(), allowDesktopArguments: true)), isTrue);
    expect(args, [null, Uri.parse('mailto:')]);
    final denied = AppleMail.compose(draft: MailDraft());
    expect(await util.launchApp(denied), isFalse);
    expect(await util.isAppInstalled(denied), isFalse);
    await util.isAppInstalled(app);
  });
}
