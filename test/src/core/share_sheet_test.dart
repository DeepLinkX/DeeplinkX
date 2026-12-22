import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x/testing.dart';
import 'package:deeplink_x_platform_interface/deeplink_x_platform_interface.dart' show LauncherUtilPlatformFallback;
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

class _Chooser extends LauncherUtilPlatformFallback {
  bool reject = false;
  final seen = <AndroidIntentOption>[];
  @override
  Future<void> launchChooser(AndroidIntentOption options, String title) async {
    expect(title, 'Pick');
    seen.add(options);
    if (reject) {
      throw PlatformException(code: 'no_handler');
    }
  }
}

void main() {
  for (final host in PlatformType.values.where((host) => host != PlatformType.android)) {
    test('shareText never dispatches on $host', () async {
      final chooser = _Chooser();
      final intents = DeeplinkX(launcherUtil: FakeLauncher(host, androidPlatform: chooser)).androidIntents;
      for (final text in ['Hello', ' ']) {
        final result = await intents.shareText(text: text, chooserTitle: 'Pick');
        expect((result as AndroidIntentFailed<void>).reason, AndroidIntentFailure.unsupportedPlatform);
      }
      expect(chooser.seen, isEmpty);
    });
  }

  test('reports missing Android handler without a fallback', () async {
    final chooser = _Chooser()..reject = true;
    final intents = DeeplinkX(launcherUtil: FakeLauncher(PlatformType.android, androidPlatform: chooser))
        .androidIntents;
    final result = await intents.shareText(text: 'https://example.com/', chooserTitle: 'Pick');
    expect((result as AndroidIntentFailed<void>).reason, AndroidIntentFailure.noHandler);
    expect(chooser.seen.single.action, 'android.intent.action.SEND');
  });

  test('validates input and delegates without a target package', () async {
    final chooser = _Chooser();
    final seen = chooser.seen;
    final intents = DeeplinkX(launcherUtil: FakeLauncher(PlatformType.android, androidPlatform: chooser))
        .androidIntents;
    for (final (text, title) in [('', 'Pick'), ('Hello', ' ')]) {
      final result = await intents.shareText(text: text, chooserTitle: title);
      expect((result as AndroidIntentFailed<void>).reason, AndroidIntentFailure.invalidInput);
    }
    expect(await intents.shareText(text: 'Hi\nسلام', chooserTitle: 'Pick'), isA<AndroidIntentSucceeded<void>>());
    expect(seen.single.arguments?['android.intent.extra.TEXT'], 'Hi\nسلام');
    expect(seen.single.type, 'text/plain');
    expect(seen.first.package, isNull);
  });
}
