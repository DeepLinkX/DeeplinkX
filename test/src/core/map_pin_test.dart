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
    const point = Coordinate(latitude: 12, longitude: -34);
    await intents.viewMap(coordinate: point);
    expect(seen.single.data, 'geo:12.0,-34.0');
    await intents.viewMap(coordinate: point, label: 'A+B (x)');
    expect(seen.last.data, 'geo:0,0?q=12.0,-34.0(A%2BB+%28x%29)');
    expect(
      await intents.viewMap(coordinate: const Coordinate(latitude: 91, longitude: 10)),
      isA<AndroidIntentFailed<void>>(),
    );
    expect(seen.first.package, isNull);
  });
}
