import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Local artwork keyed by the same identifiers used by the setup CLI.
const providerAssets = <String, String>{
  'oppo_app_market': 'assets/oppo_app_market.png',
  'vivo_app_store': 'assets/vivo_app_store.png',
  'xiaomi_get_apps': 'assets/xiaomi_get_apps.png',
};

/// Stores workflows with editable inputs.
final providerSpecs = <AppSpec>[
  AppSpec(
    id: 'oppo_app_market',
    name: 'OPPO App Market',
    assetName: providerAssets['oppo_app_market']!,
    category: CatalogCategory.stores,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open store',
        apiLabel: 'OppoAppMarket.open()',
        buttonLabel: 'Open OPPO App Market',
        runner: OpenAppRunner(OppoAppMarket.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app page',
        apiLabel: 'OppoAppMarket.openAppPage(packageName)',
        buttonLabel: 'Open app page',
        fields: const [ActionField(key: 'packageName', label: 'Package name', defaultValue: 'org.telegram.messenger')],
        runner: AppActionRunner((v) => OppoAppMarket.openAppPage(packageName: v.value('packageName'))),
      ),
    ],
  ),
  AppSpec(
    id: 'vivo_app_store',
    name: 'vivo App Store',
    assetName: providerAssets['vivo_app_store']!,
    category: CatalogCategory.stores,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open store',
        apiLabel: 'VivoAppStore.open()',
        buttonLabel: 'Open vivo App Store',
        runner: OpenAppRunner(VivoAppStore.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app page',
        apiLabel: 'VivoAppStore.openAppPage(packageName)',
        buttonLabel: 'Open app page',
        fields: const [ActionField(key: 'packageName', label: 'Package name', defaultValue: 'org.telegram.messenger')],
        runner: AppActionRunner((v) => VivoAppStore.openAppPage(packageName: v.value('packageName'))),
      ),
    ],
  ),
  AppSpec(
    id: 'xiaomi_get_apps',
    name: 'Xiaomi GetApps',
    assetName: providerAssets['xiaomi_get_apps']!,
    category: CatalogCategory.stores,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open store',
        apiLabel: 'XiaomiGetApps.open()',
        buttonLabel: 'Open Xiaomi GetApps',
        runner: OpenAppRunner(XiaomiGetApps.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app page',
        apiLabel: 'XiaomiGetApps.openAppPage(packageName)',
        buttonLabel: 'Open app page',
        fields: const [ActionField(key: 'packageName', label: 'Package name', defaultValue: 'org.telegram.messenger')],
        runner: AppActionRunner((v) => XiaomiGetApps.openAppPage(packageName: v.value('packageName'))),
      ),
    ],
  ),
];
