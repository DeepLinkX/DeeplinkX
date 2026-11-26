import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/widgets/screen_header.dart';
import 'package:material_ui/material_ui.dart';

/// Runs explicit intent operations against components owned by the example app.
class AndroidIntentsPage extends StatefulWidget {
  /// Creates the Android intent demo.
  const AndroidIntentsPage({super.key});

  @override
  State<AndroidIntentsPage> createState() => _AndroidIntentsPageState();
}

class _AndroidIntentsPageState extends State<AndroidIntentsPage> {
  final _launcher = DeeplinkX();
  String? _status;
  bool _busy = false;
  static const _package = 'io.github.deeplinkx.demo';
  static const _view = AndroidIntentOption(
    action: 'android.intent.action.VIEW',
    data: 'deeplinkx-demo://inspect',
    package: _package,
  );
  static const _operations = [
    'launch',
    'launchChooser',
    'canResolveActivity',
    'getResolvedActivity',
    'parseAndLaunch',
    'sendBroadcast',
    'sendService',
  ];

  Future<void> _run(String operation) async {
    setState(() => _busy = true);
    final intents = _launcher.androidIntents;
    final result = await switch (operation) {
      'launch' => intents.launch(_view),
      'launchChooser' => intents.launchChooser(_view, title: 'Open DeeplinkX demo'),
      'canResolveActivity' => intents.canResolveActivity(_view),
      'getResolvedActivity' => intents.getResolvedActivity(_view),
      'parseAndLaunch' => intents.parseAndLaunch('intent://inspect#Intent;scheme=deeplinkx-demo;package=$_package;end'),
      'sendBroadcast' => intents.sendBroadcast(
        const AndroidIntentOption(action: '$_package.PING', package: _package, componentName: '$_package.DemoReceiver'),
      ),
      'sendService' => intents.sendService(
        const AndroidIntentOption(action: '$_package.PING', package: _package, componentName: '$_package.DemoService'),
      ),
      _ => throw StateError('Unknown intent operation'),
    };
    if (!mounted) {
      return;
    }
    setState(() {
      _busy = false;
      _status = switch (result) {
        AndroidIntentFailed(:final reason) => reason.name,
        AndroidIntentSucceeded<bool>(:final value) => 'Visible handler: $value',
        AndroidIntentSucceeded<AndroidResolvedActivity>(:final value) => value.activityName,
        AndroidIntentSucceeded() => 'Request accepted',
      };
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Column(
        children: [
          const ScreenHeader(title: 'Android intents'),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Text(
                  _launcher.currentPlatform == PlatformType.android
                      ? 'Run an operation against this demo app.'
                      : 'These operations require an Android device.',
                ),
                if (_status != null) Padding(padding: const EdgeInsets.symmetric(vertical: 12), child: Text(_status!)),
                for (final operation in _operations)
                  ListTile(
                    title: Text(operation),
                    onTap: _busy || _launcher.currentPlatform != PlatformType.android ? null : () => _run(operation),
                  ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
