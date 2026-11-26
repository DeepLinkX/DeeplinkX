import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('Android resolves the demo activity and preserves missing package targets', (tester) async {
    final launcher = DeeplinkX();
    expect(launcher.currentPlatform, PlatformType.android);
    const own = AndroidIntentOption(
      action: 'android.intent.action.MAIN',
      package: 'io.github.deeplinkx.demo',
      componentName: 'io.github.deeplinkx.demo.MainActivity',
    );
    final resolved = await launcher.androidIntents.getResolvedActivity(own);
    expect((resolved as AndroidIntentSucceeded<AndroidResolvedActivity>).value.packageName, own.package);
    const uri = 'deeplinkx-demo://inspect';
    const control = AndroidIntentOption(action: 'action_view', data: uri);
    final available = await launcher.androidIntents.getResolvedActivity(control);
    expect((available as AndroidIntentSucceeded<AndroidResolvedActivity>).value.packageName, own.package);
    final visible = await launcher.androidIntents.canResolveActivity(control);
    expect((visible as AndroidIntentSucceeded<bool>).value, isTrue);
    const missing = AndroidIntentOption(action: 'action_view', data: uri, package: 'io.github.deeplinkx.nonexistent');
    final failed = await launcher.androidIntents.launch(missing);
    expect((failed as AndroidIntentFailed<void>).reason, AndroidIntentFailure.noHandler);
    const service = AndroidIntentOption(
      action: 'io.github.deeplinkx.demo.PING',
      package: 'io.github.deeplinkx.demo',
      componentName: 'io.github.deeplinkx.demo.DemoService',
    );
    const receiver = AndroidIntentOption(
      action: 'io.github.deeplinkx.demo.PING',
      package: 'io.github.deeplinkx.demo',
      componentName: 'io.github.deeplinkx.demo.DemoReceiver',
    );
    expect(await launcher.androidIntents.sendBroadcast(receiver), isA<AndroidIntentSucceeded<void>>());
    expect(await launcher.androidIntents.sendService(service), isA<AndroidIntentSucceeded<void>>());
    final missingService = await launcher.androidIntents.sendService(missing);
    expect((missingService as AndroidIntentFailed<void>).reason, AndroidIntentFailure.noHandler);
    expect(
      await launcher.androidIntents.parseAndLaunch(
        'intent://inspect#Intent;scheme=deeplinkx-demo;package=io.github.deeplinkx.demo;end',
      ),
      isA<AndroidIntentSucceeded<void>>(),
    );
    expect(await launcher.androidIntents.launch(own), isA<AndroidIntentSucceeded<void>>());
    expect(
      await launcher.androidIntents.launchChooser(control, title: 'Open demo'),
      isA<AndroidIntentSucceeded<void>>(),
    );
  });
}
