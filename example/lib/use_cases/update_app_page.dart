import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/use_cases/use_case_support.dart';
import 'package:deeplink_x_example/widgets/blocks.dart';
import 'package:deeplink_x_example/widgets/screen_header.dart';
import 'package:material_ui/material_ui.dart';

/// Demonstrates automatic and manual store selection for an app update flow.
class UpdateAppPage extends StatefulWidget {
  /// Creates the update-app use case.
  const UpdateAppPage({this.deeplinkX, this.readPackageName = CurrentAppPage.packageName, super.key});

  /// Reads the running build's Android package name when the user requests it.
  final Future<String> Function() readPackageName;

  /// Optional launcher override used by widget tests.
  final DeeplinkX? deeplinkX;

  @override
  State<UpdateAppPage> createState() => _UpdateAppPageState();
}

class _UpdateAppPageState extends State<UpdateAppPage> {
  bool _openingMarket = false;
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

  Future<void> _openAndroidMarket() async {
    if (_openingMarket) {
      return;
    }
    setState(() => _openingMarket = true);
    final result = await _deeplinkX.redirectToStore(
      storeActions: [AndroidMarket.openAppPage(packageName: 'org.telegram.messenger')],
    );
    if (!mounted) {
      return;
    }
    setState(() => _openingMarket = false);
    showLaunchResult(context, succeeded: result.succeeded);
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
                if (_deeplinkX.currentPlatform == PlatformType.android) ...[
                  OutlinedButton(
                    key: const ValueKey('open-android-market'),
                    onPressed: _openingMarket ? null : _openAndroidMarket,
                    child: const Text('Let Android choose a store'),
                  ),
                  const SizedBox(height: 12),
                  _AndroidOrder(launcher: _deeplinkX, readPackageName: widget.readPackageName),
                  const SizedBox(height: 12),
                ],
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

enum _Destination {
  play('Google Play'),
  bazaar('Cafe Bazaar'),
  myket('Myket'),
  huawei('AppGallery'),
  xiaomi('Xiaomi GetApps'),
  oppo('OPPO App Market'),
  vivo('vivo App Store'),
  market('System market');

  const _Destination(this.label);
  final String label;
}

class _AndroidOrder extends StatefulWidget {
  const _AndroidOrder({required this.launcher, required this.readPackageName});

  final DeeplinkX launcher;
  final Future<String> Function() readPackageName;

  @override
  State<_AndroidOrder> createState() => _AndroidOrderState();
}

class _AndroidOrderState extends State<_AndroidOrder> {
  final _order = _Destination.values.toList();
  final _enabled = {
    _Destination.play,
    _Destination.bazaar,
    _Destination.myket,
    _Destination.huawei,
    _Destination.market,
  };
  final _appGalleryId = TextEditingController();
  bool _current = false;
  bool _web = false;
  bool _busy = false;
  String? _result;
  String? _routes;

  @override
  void dispose() {
    _appGalleryId.dispose();
    super.dispose();
  }

  bool _available(_Destination destination) =>
      destination != _Destination.huawei || !_current || _appGalleryId.text.trim().isNotEmpty;

  void _change([VoidCallback? update]) {
    setState(() {
      update?.call();
      _result = null;
      _routes = null;
    });
  }

  List<StoreOpenAppPageAction> _actions(List<_Destination> selected, String packageName) => [
    for (final destination in selected)
      switch (destination) {
        _Destination.play => PlayStore.openAppPage(packageName: packageName),
        _Destination.bazaar => CafeBazaarStore.openAppPage(packageName: packageName),
        _Destination.myket => MyketStore.openAppPage(packageName: packageName),
        _Destination.huawei =>
          _current
              ? HuaweiAppGalleryStore.openAppPage(packageName: packageName, appId: _appGalleryId.text.trim())
              : Telegram().storeActions.whereType<HuaweiAppGalleryStoreOpenAppPageAction>().single,
        _Destination.xiaomi => XiaomiGetApps.openAppPage(packageName: packageName),
        _Destination.oppo => OppoAppMarket.openAppPage(packageName: packageName),
        _Destination.vivo => VivoAppStore.openAppPage(packageName: packageName),
        _Destination.market => AndroidMarket.openAppPage(packageName: packageName),
      },
  ];

  Future<void> _launch(List<_Destination> selected) async {
    if (_busy) {
      return;
    }
    _change(() => _busy = true);
    try {
      final String packageName;
      try {
        packageName = _current ? await widget.readPackageName() : 'org.telegram.messenger';
      } on Object {
        if (mounted) {
          setState(() => _result = 'Could not read the Android package name. Try again.');
        }
        return;
      }
      if (!mounted) {
        return;
      }
      final actions = _actions(selected, packageName);
      final fallback = _web ? DeeplinkFallback.storeThenWeb : DeeplinkFallback.none;
      final preview = widget.launcher.previewStores(actions, fallback: fallback);
      setState(() => _routes = '$packageName · ${preview.map((route) => route.name).join(' → ')}');
      final result = await widget.launcher.redirectToStore(storeActions: actions, fallback: fallback);
      if (!mounted) {
        return;
      }
      setState(() {
        _result = switch (result) {
          DeeplinkLaunchSucceeded(:final selectedCandidate, :final route, :final usedFallback) =>
            '${selected[actions.indexWhere((action) => identical(action, selectedCandidate))].label} · '
                '${route.name} · ${usedFallback ? 'fallback' : 'primary'}',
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
    final selected = _order.where(_available).where(_enabled.contains).toList();
    return BlockCard(
      child: Material(
        type: MaterialType.transparency,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const TitleBlock(
              title: 'Android store order',
              description:
                  'Choose stores and move them up to try them earlier. The demo build may have no public listing.',
            ),
            SwitchListTile(
              title: const Text('Use this app instead of Telegram'),
              value: _current,
              onChanged: _busy ? null : (value) => _change(() => _current = value),
            ),
            if (_current)
              TextField(
                controller: _appGalleryId,
                enabled: !_busy,
                decoration: const InputDecoration(
                  labelText: 'AppGallery ID for this build',
                  helperText: 'Leave blank to skip AppGallery.',
                ),
                onChanged: (_) => _change(),
              ),
            SwitchListTile(
              title: const Text('Try web listings last'),
              value: _web,
              onChanged: _busy ? null : (value) => _change(() => _web = value),
            ),
            for (final destination in _order)
              CheckboxListTile(
                value: selected.contains(destination),
                title: Text(destination.label),
                onChanged: _busy || !_available(destination)
                    ? null
                    : (value) => _change(() {
                        if (value ?? false) {
                          _enabled.add(destination);
                        } else {
                          _enabled.remove(destination);
                        }
                      }),
                secondary: IconButton(
                  tooltip: 'Move ${destination.label} up',
                  icon: const Icon(Icons.arrow_upward),
                  onPressed: _busy || _order.first == destination || !_available(destination)
                      ? null
                      : () => _change(() {
                          final index = _order.indexOf(destination);
                          _order.insert(index - 1, _order.removeAt(index));
                        }),
                ),
              ),
            NoteText(selected.isEmpty ? 'Select at least one destination' : selected.map((d) => d.label).join(' → ')),
            if (_routes != null) NoteText(_routes!),
            FilledButton(
              onPressed: _busy || selected.isEmpty ? null : () => _launch(selected),
              child: const Text('Try store order'),
            ),
            if (_result != null) NoteText(_result!),
          ],
        ),
      ),
    );
  }
}
