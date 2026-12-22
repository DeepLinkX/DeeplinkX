import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x/testing.dart';
import 'package:deeplink_x_platform_interface/deeplink_x_platform_interface.dart' show LauncherUtilPlatformFallback;
import 'package:flutter_test/flutter_test.dart';

class _Chooser extends LauncherUtilPlatformFallback {
  final seen = <AndroidIntentOption>[];
  @override
  Future<void> launchChooser(AndroidIntentOption options, String title) async {
    expect(title, 'Pick');
    seen.add(options);
  }
}

void main() {
  test('validates input and delegates without a target package', () async {
    final chooser = _Chooser();
    final seen = chooser.seen;
    final intents = DeeplinkX(launcherUtil: FakeLauncher(PlatformType.android, androidPlatform: chooser))
        .androidIntents;
    expect(await intents.shareText(text: '', chooserTitle: 'Pick'), isA<AndroidIntentFailed<void>>());
    expect(await intents.shareText(text: 'Hello', chooserTitle: ' '), isA<AndroidIntentFailed<void>>());
    expect(await intents.shareText(text: 'Hi\nسلام', chooserTitle: 'Pick'), isA<AndroidIntentSucceeded<void>>());
    expect(seen.single.arguments?['android.intent.extra.TEXT'], 'Hi\nسلام');
    expect(seen.single.type, 'text/plain');
    expect(seen.first.package, isNull);
  });
}
