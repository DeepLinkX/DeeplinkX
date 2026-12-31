import 'package:deeplink_x/src/desktop/macos.dart';
import 'package:deeplink_x_platform_interface/deeplink_x_platform_interface.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('deeplink_x_macos');
  const id = 'ch.protonmail.desktop';
  final original = LauncherUtilPlatform.instance;
  DeeplinkXMacOS.registerWith();
  final launcher = LauncherUtilPlatform.instance;
  tearDownAll(() => LauncherUtilPlatform.instance = original);
  final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  test('keeps identity and the exact encoded mailto URI through the channel', () async {
    final calls = <MethodCall>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call);
      return true;
    });
    final uri = Uri.parse(
      'mailto:a%2Bb@example.org?cc=c%40example.org&bcc=b%40example.org&subject=A%20%26%20B&body=One%0D%0ATwo',
    );
    expect(await launcher.isAppInstalledByPackageName(id), isTrue);
    expect(await launcher.launchAppByPackageName(id), isTrue);
    expect(await launcher.launchNativeUrl(uri, packageName: id), isTrue);
    expect(calls.map((c) => c.method), ['isBundleIDAvailable', 'openApplication', 'openMail']);
    expect(calls[0].arguments, {'bundleID': id});
    expect(calls[1].arguments, {'id': id});
    expect(calls[2].arguments, {'id': id, 'uri': uri.toString()});
  });
  test('rejects invalid URLs without dispatch or a generic handler', () async {
    messenger.setMockMethodCallHandler(channel, (_) async => fail('unexpected call'));
    expect(await launcher.launchNativeUrl(Uri.parse('mailto:')), isFalse);
    for (final value in ['https://example.org', 'mailto://example.org', 'mailto:a@example.com#other']) {
      expect(await launcher.launchNativeUrl(Uri.parse(value), packageName: id), isFalse);
    }
  });
  test('missing or declined target reports false', () async {
    for (final answer in <bool?>[null, false]) {
      messenger.setMockMethodCallHandler(channel, (_) async => answer);
      expect(await launcher.isAppInstalledByPackageName(id), isFalse);
      expect(await launcher.launchAppByPackageName(id), isFalse);
      expect(await launcher.launchNativeUrl(Uri.parse('mailto:'), packageName: id), isFalse);
    }
  });
  test('preserves platform failures', () async {
    messenger.setMockMethodCallHandler(channel, (_) async => throw PlatformException(code: 'failed'));
    await expectLater(
      launcher.launchNativeUrl(Uri.parse('mailto:'), packageName: id),
      throwsA(isA<PlatformException>()),
    );
  });
}
