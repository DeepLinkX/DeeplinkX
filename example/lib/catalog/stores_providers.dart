import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Local artwork keyed by the same identifiers used by the setup CLI.
const providerAssets = <String, String>{
  'amazon_appstore': 'assets/amazon_appstore.png',
  'galaxy_store': 'assets/galaxy_store.png',
  'ru_store': 'assets/ru_store.png',
};

/// Stores workflows with editable inputs.
final providerSpecs = <AppSpec>[
  AppSpec(
    id: 'amazon_appstore',
    name: 'Amazon Appstore',
    assetName: providerAssets['amazon_appstore']!,
    category: CatalogCategory.stores,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open store',
        apiLabel: 'AmazonAppstore.open()',
        buttonLabel: 'Open Amazon Appstore',
        runner: OpenAppRunner(AmazonAppstore.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app page',
        apiLabel: 'AmazonAppstore.openAppPage(packageName)',
        buttonLabel: 'Open app page',
        fields: const [ActionField(key: 'packageName', label: 'Package name', defaultValue: 'org.telegram.messenger')],
        runner: AppActionRunner((v) => AmazonAppstore.openAppPage(packageName: v.value('packageName'))),
      ),
    ],
  ),
  AppSpec(
    id: 'galaxy_store',
    name: 'Galaxy Store',
    assetName: providerAssets['galaxy_store']!,
    category: CatalogCategory.stores,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open store',
        apiLabel: 'GalaxyStore.open()',
        buttonLabel: 'Open Galaxy Store',
        runner: OpenAppRunner(GalaxyStore.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app page',
        apiLabel: 'GalaxyStore.openAppPage(packageName)',
        buttonLabel: 'Open app page',
        fields: const [ActionField(key: 'packageName', label: 'Package name', defaultValue: 'org.telegram.messenger')],
        runner: AppActionRunner((v) => GalaxyStore.openAppPage(packageName: v.value('packageName'))),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Rate app',
        apiLabel: 'GalaxyStore.rateApp(packageName)',
        buttonLabel: 'Rate app',
        fields: const [ActionField(key: 'packageName', label: 'Package name', defaultValue: 'org.telegram.messenger')],
        runner: AppActionRunner((v) => GalaxyStore.rateApp(packageName: v.value('packageName'))),
      ),
    ],
  ),
  AppSpec(
    id: 'ru_store',
    name: 'RuStore',
    assetName: providerAssets['ru_store']!,
    category: CatalogCategory.stores,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open store',
        apiLabel: 'RuStore.open()',
        buttonLabel: 'Open RuStore',
        runner: OpenAppRunner(RuStore.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app page',
        apiLabel: 'RuStore.openAppPage(packageName)',
        buttonLabel: 'Open app page',
        fields: const [ActionField(key: 'packageName', label: 'Package name', defaultValue: 'org.telegram.messenger')],
        runner: AppActionRunner((v) => RuStore.openAppPage(packageName: v.value('packageName'))),
      ),
    ],
  ),
];
