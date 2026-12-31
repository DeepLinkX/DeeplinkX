import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x/testing.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('validates input and delegates without a target package', () async {
    final seen = <AndroidIntentOption>[];
    final intents = DeeplinkX(
      launcherUtil: FakeLauncher(
        PlatformType.android,
        openIntent: (i) {
          seen.add(i);
          return true;
        },
      ),
    ).androidIntents;
    expect(await intents.searchMap(query: ' '), isA<AndroidIntentFailed<void>>());
    expect(await intents.searchMap(query: 'A+B & تهران'), isA<AndroidIntentSucceeded<void>>());
    expect(Uri.parse(seen.single.data!).queryParameters['q'], 'A+B & تهران');
    expect(await const AndroidIntents(PlatformType.ios).searchMap(query: 'a'), isA<AndroidIntentFailed<void>>());
    expect(seen.first.package, isNull);
  });
}
