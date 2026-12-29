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
