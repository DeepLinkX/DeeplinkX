import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  // Keep the real platform lookup isolated from PackageInfo's cached test data.
  test('skips unsupported hosts and allows retry after a platform error', () async {
    const channel = MethodChannel('dev.fluttercommunity.plus/package_info');
    var reads = 0;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(channel, (call) async {
      if (++reads == 1) {
        throw PlatformException(code: 'unavailable');
      }
      return {'packageName': 'app.example.beta'};
    });
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    await expectLater(CurrentAppPage.packageName(), throwsUnsupportedError);
    expect(reads, 0);
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    await expectLater(CurrentAppPage.packageName(), throwsA(isA<PlatformException>()));
    expect(await CurrentAppPage.packageName(), 'app.example.beta');
    expect(reads, 2);
  });
}
