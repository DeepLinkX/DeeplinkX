import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Local artwork keyed by the same identifiers used by the setup CLI.
const providerAssets = <String, String>{
  'flathub': 'assets/flathub.png',
  'snap_store': 'assets/snap_store.png',
};

/// Stores workflows with editable inputs.
final providerSpecs = <AppSpec>[
  AppSpec(
    id: 'flathub',
    name: 'Flathub',
    assetName: providerAssets['flathub']!,
    category: CatalogCategory.stores,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open store',
        apiLabel: 'Flathub.open()',
        buttonLabel: 'Open Flathub',
        runner: OpenAppRunner(Flathub.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app page',
        apiLabel: 'Flathub.openAppPage(appId)',
        buttonLabel: 'Open app page',
        fields: const [ActionField(key: 'appId', label: 'App ID', defaultValue: 'org.telegram.desktop')],
        runner: AppActionRunner((v) => Flathub.openAppPage(appId: v.value('appId'))),
      ),
    ],
  ),
  AppSpec(
    id: 'snap_store',
    name: 'Snap Store',
    assetName: providerAssets['snap_store']!,
    category: CatalogCategory.stores,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open store',
        apiLabel: 'SnapStore.open()',
        buttonLabel: 'Open Snap Store',
        runner: OpenAppRunner(SnapStore.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app page',
        apiLabel: 'SnapStore.openAppPage(snap)',
        buttonLabel: 'Open app page',
        fields: const [ActionField(key: 'snap', label: 'Snap', defaultValue: 'telegram-desktop')],
        runner: AppActionRunner((v) => SnapStore.openAppPage(snap: v.value('snap'))),
      ),
    ],
  ),
];
