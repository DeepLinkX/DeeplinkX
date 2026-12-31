import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x/testing.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('MailRu targets only the requested client', () async {
    final app = MailRu.open();
    final draft = MailDraft(to: ['a+tag@example.org'], subject: 'A & B', body: 'سلام');
    final action = MailRu.compose(draft: draft, allowDesktopArguments: true);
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
        expect(MailRu.compose(draft: draft).supportedPlatforms, isNot(contains(p)));
        expect(
          MailRu.compose(draft: MailDraft(bcc: ['a@b.c']), allowDesktopArguments: true).supportedPlatforms,
          isNot(contains(p)),
        );
      }
    }
  });
  test('MyMail targets only the requested client', () async {
    final app = MyMail.open();
    final draft = MailDraft(to: ['a+tag@example.org'], subject: 'A & B', body: 'سلام');
    final action = MyMail.compose(draft: draft, allowDesktopArguments: true);
    expect(action.providerId, app.providerId);
    expect(action.androidPackageName, app.androidPackageName);
    expect(action.macosBundleIdentifier, app.macosBundleIdentifier);
    expect(action.customScheme, app.customScheme);
    expect(action.website, app.website);
    expect(app.storeActions, hasLength(1));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '722120997');
    expect(action.androidIntentOptions.package, app.androidPackageName);
    expect(action.androidIntentOptions.data, draft.toUri().toString());
    expect(action.androidIntentOptions.action, 'android.intent.action.SENDTO');
    expect(action.supportedPlatforms, unorderedEquals(<PlatformType>[]));
    expect(app.supportedPlatforms, unorderedEquals(<PlatformType>[PlatformType.ios]));
    for (final p in PlatformType.values) {
      final dl = DeeplinkX(launcherUtil: FakeLauncher(p));
      expect(dl.webLink(action), isNull);
      expect((await dl.launchApp(app, fallback: DeeplinkFallback.none)).succeeded, app.supportedPlatforms.contains(p));
      expect((await dl.launchAction(action)).succeeded, action.supportedPlatforms.contains(p));
      expect(dl.preview(action).length, action.supportedPlatforms.contains(p) ? 1 : 0);
      if (app.desktopTargets.containsKey(p)) {
        expect(MyMail.compose(draft: draft).supportedPlatforms, isNot(contains(p)));
        expect(
          MyMail.compose(draft: MailDraft(bcc: ['a@b.c']), allowDesktopArguments: true).supportedPlatforms,
          isNot(contains(p)),
        );
      }
    }
  });
  test('ordered compose stops after an accepted handoff', () async {
    final dl = DeeplinkX(launcherUtil: FakeLauncher(PlatformType.android));
    final a = MailRu.compose(draft: MailDraft(), allowDesktopArguments: true);
    expect((await dl.launchMailComposer([])).succeeded, isFalse);
    expect((await dl.launchMailComposer([a, a]) as DeeplinkLaunchSucceeded).selectedCandidate, same(a));
  });
}
