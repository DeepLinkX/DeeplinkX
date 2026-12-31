import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x/testing.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('system handler skips package probes and never uses a web fallback', () async {
    expect(() => SystemSms.compose(number: '*123#'), throwsArgumentError);
    final action = SystemSms.compose(number: '+12025550123');
    expect(action.androidPackageName, isNull);
    expect(action.macosBundleIdentifier, isNull);
    expect(action.customScheme, 'sms');
    expect(action.website, action.uri);
    final dl = DeeplinkX(
      launcherUtil: FakeLauncher(
        PlatformType.android,
        installed: (_) => fail('probe'),
        openIntent: (i) {
          expect(i.action, 'android.intent.action.SENDTO');
          expect(i.data, startsWith('smsto:'));
          expect(i.package, isNull);
          return false;
        },
      ),
    );
    expect(dl.preview(action), [DeeplinkRoute.intent]);
    expect((await dl.launchAction(action)).succeeded, isFalse);
    final ios = DeeplinkX(launcherUtil: FakeLauncher(PlatformType.ios, openUrl: (uri) => uri.scheme == 'sms'));
    expect((await ios.launchAction(action)).succeeded, isTrue);
    for (final host in PlatformType.values.where((p) => p != PlatformType.android)) {
      final requests = <Uri>[];
      final client = DeeplinkX(
        launcherUtil: FakeLauncher(
          host,
          installed: (_) => fail('System handlers require no provider lookup'),
          openIntent: (_) => fail('Android only'),
          openUrl: (uri) {
            requests.add(uri);
            return false;
          },
        ),
      );
      expect(client.preview(action), [DeeplinkRoute.appLink]);
      expect(requests, isEmpty);
      final result = await client.launchAction(action);
      expect(requests, [action.uri]);
      expect((result as DeeplinkLaunchFailed).reason, DeeplinkFailureReason.launchRejected);
      final accepted = DeeplinkX(launcherUtil: FakeLauncher(host, openUrl: (uri) => uri == action.uri));
      expect((await accepted.launchAction(action)).succeeded, isTrue);
    }
  });
}
