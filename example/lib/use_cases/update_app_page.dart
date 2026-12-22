import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/use_cases/use_case_support.dart';
import 'package:deeplink_x_example/widgets/blocks.dart';
import 'package:deeplink_x_example/widgets/screen_header.dart';
import 'package:material_ui/material_ui.dart';

/// Demonstrates automatic and manual store selection for an app update flow.
class UpdateAppPage extends StatefulWidget {
  /// Creates the update-app use case.
  const UpdateAppPage({this.deeplinkX, super.key});

  /// Optional launcher override used by widget tests.
  final DeeplinkX? deeplinkX;

  @override
  State<UpdateAppPage> createState() => _UpdateAppPageState();
}

class _UpdateAppPageState extends State<UpdateAppPage> {
  late final DeeplinkX _deeplinkX = widget.deeplinkX ?? DeeplinkX();
  late final List<LaunchOption<StoreOpenAppPageAction>> _options = Telegram().storeActions
      .map(_storeOption)
      .toList(growable: false);

  LaunchOption<StoreOpenAppPageAction> _storeOption(StoreOpenAppPageAction action) {
    if (action is PlayStoreOpenAppPageAction) {
      return LaunchOption(
        id: 'play-store',
        title: 'Google Play Store',
        app: action,
        fallbackLabel: 'Browser listing',
        assetName: 'assets/google_play.png',
      );
    }
    if (action is HuaweiAppGalleryStoreOpenAppPageAction) {
      return LaunchOption(
        id: 'huawei-appgallery',
        title: 'Huawei AppGallery',
        app: action,
        fallbackLabel: 'Browser listing',
        assetName: 'assets/huawei.png',
      );
    }
    if (action is IOSAppStoreOpenAppPageAction) {
      return LaunchOption(
        id: 'ios-app-store',
        title: 'iOS App Store',
        app: action,
        fallbackLabel: 'Browser listing',
        assetName: 'assets/apple.png',
      );
    }
    if (action is MicrosoftStoreOpenAppPageAction) {
      return LaunchOption(
        id: 'microsoft-store',
        title: 'Microsoft Store',
        app: action,
        fallbackLabel: 'Browser listing',
        assetName: 'assets/microsoft.png',
      );
    }
    if (action is! MacAppStoreOpenAppPageAction) {
      throw UnsupportedError('Unknown store action');
    }
    return LaunchOption(
      id: 'mac-app-store',
      title: 'Mac App Store',
      app: action,
      fallbackLabel: 'Browser listing',
      assetName: 'assets/apple.png',
    );
  }

  Future<void> _showStores() async {
    await showLaunchSelector<StoreOpenAppPageAction>(
      context: context,
      title: 'Choose a store',
      automaticSubtitle: 'Open the first Telegram store listing that matches this platform.',
      deeplinkX: _deeplinkX,
      options: _options,
      onAutomatic: () => _deeplinkX.redirectToStore(storeActions: _options.map((option) => option.app).toList()),
      onSelected: _deeplinkX.launchAction,
      pickLabel: 'Or pick a store',
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Column(
        children: [
          const ScreenHeader(title: 'Update App'),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
              children: [
                HeroCard(
                  assetName: 'assets/telegram.png',
                  title: 'Telegram update available',
                  description: 'Version 12.0 includes performance and reliability improvements.',
                  buttonIcon: Icons.system_update_rounded,
                  buttonLabel: 'Choose update store',
                  buttonKey: const ValueKey('open-store-selector'),
                  onPressed: _showStores,
                ),
                const SizedBox(height: 12),
                if (_deeplinkX.currentPlatform == PlatformType.android) _AndroidOrder(launcher: _deeplinkX),
                const NoteText(
                  'Automatic selection uses Telegram’s store metadata and the current platform. Manual options remain visible so their browser fallbacks can also be tested.',
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

class _AndroidOrder extends StatefulWidget {
  const _AndroidOrder({required this.launcher});
  final DeeplinkX launcher;

  @override
  State<_AndroidOrder> createState() => _AndroidOrderState();
}

class _AndroidOrderState extends State<_AndroidOrder> {
  bool _current = false;
  bool _web = false;
  bool _busy = false;
  String? _result;
  final _order = ['Google Play', 'Cafe Bazaar', 'Myket', 'System market'];
  final _enabled = {'Google Play', 'Cafe Bazaar', 'Myket', 'System market'};

  List<StoreOpenAppPageAction> _actions() {
    const package = 'org.telegram.messenger';
    return [
      for (final name in _order.where(_enabled.contains))
        switch (name) {
          'Google Play' => _current ? PlayStore.openCurrentAppPage() : PlayStore.openAppPage(packageName: package),
          'Cafe Bazaar' =>
            _current ? CafeBazaarStore.openCurrentAppPage() : CafeBazaarStore.openAppPage(packageName: package),
          'Myket' => _current ? MyketStore.openCurrentAppPage() : MyketStore.openAppPage(packageName: package),
          'System market' =>
            _current ? AndroidMarket.openCurrentAppPage() : AndroidMarket.openAppPage(packageName: package),
          _ => throw StateError('Unknown destination'),
        },
    ];
  }

  DeeplinkFallback get _policy => _web ? DeeplinkFallback.storeThenWeb : DeeplinkFallback.none;

  Future<void> _launch() async {
    setState(() {
      _busy = true;
      _result = null;
    });
    try {
      final result = await widget.launcher.redirectToStore(storeActions: _actions(), fallback: _policy);
      if (!mounted) {
        return;
      }
      setState(() {
        _result = switch (result) {
          DeeplinkLaunchSucceeded(:final route) => 'Accepted via ${route.name}',
          DeeplinkLaunchFailed(:final reason) => 'Failed with ${reason.name}',
        };
      });
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final routes = widget.launcher.previewStores(_actions(), fallback: _policy);
    return BlockCard(
      child: Material(
        type: MaterialType.transparency,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const TitleBlock(
              title: 'Android store order',
              description:
                  'Select destinations and move a store up to try it earlier. The demo app may have no public listing.',
            ),
            SwitchListTile(
              title: const Text('Use this app instead of Telegram'),
              value: _current,
              onChanged: _busy
                  ? null
                  : (v) => setState(() {
                      _current = v;
                      _result = null;
                    }),
            ),
            SwitchListTile(
              title: const Text('Try web listings last'),
              value: _web,
              onChanged: _busy
                  ? null
                  : (v) => setState(() {
                      _web = v;
                      _result = null;
                    }),
            ),
            for (final name in _order)
              CheckboxListTile(
                value: _enabled.contains(name),
                title: Text(name),
                onChanged: _busy
                    ? null
                    : (v) => setState(() {
                        if (v ?? false) {
                          _enabled.add(name);
                        } else {
                          _enabled.remove(name);
                        }
                        _result = null;
                      }),
                secondary: IconButton(
                  tooltip: 'Move $name up',
                  icon: const Icon(Icons.arrow_upward),
                  onPressed: _busy || _order.first == name
                      ? null
                      : () => setState(() {
                          final index = _order.indexOf(name);
                          _order.insert(index - 1, _order.removeAt(index));
                          _result = null;
                        }),
                ),
              ),
            NoteText(routes.isEmpty ? 'Select at least one destination' : routes.map((r) => r.name).join(' → ')),
            FilledButton(onPressed: _busy || routes.isEmpty ? null : _launch, child: const Text('Try store order')),
            if (_result != null) NoteText(_result!),
          ],
        ),
      ),
    );
  }
}
