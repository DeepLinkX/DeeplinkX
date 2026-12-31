import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Local artwork keyed by the same identifiers used by the setup CLI.
const providerAssets = <String, String>{
  'alt_store_classic': 'assets/alt_store_classic.png',
  'alt_store_pal': 'assets/alt_store_pal.png',
};

/// Stores workflows with editable inputs.
final providerSpecs = <AppSpec>[
  AppSpec(
    id: 'alt_store_classic',
    name: 'AltStore Classic',
    assetName: providerAssets['alt_store_classic']!,
    category: CatalogCategory.stores,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open store',
        apiLabel: 'AltStoreClassic.open()',
        buttonLabel: 'Open AltStore Classic',
        runner: OpenAppRunner(AltStoreClassic.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app page',
        apiLabel: 'AltStoreClassic.openAppPage(bundleId)',
        buttonLabel: 'Open app page',
        fields: const [ActionField(key: 'bundleId', label: 'Bundle ID', defaultValue: 'org.example.app')],
        runner: AppActionRunner((v) => AltStoreClassic.openAppPage(bundleId: v.value('bundleId'))),
      ),
    ],
  ),
  AppSpec(
    id: 'alt_store_pal',
    name: 'AltStore PAL',
    assetName: providerAssets['alt_store_pal']!,
    category: CatalogCategory.stores,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open store',
        apiLabel: 'AltStorePal.open()',
        buttonLabel: 'Open AltStore PAL',
        runner: OpenAppRunner(AltStorePal.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app page',
        apiLabel: 'AltStorePal.openAppPage(bundleId)',
        buttonLabel: 'Open app page',
        fields: const [ActionField(key: 'bundleId', label: 'Bundle ID', defaultValue: 'org.example.app')],
        runner: AppActionRunner((v) => AltStorePal.openAppPage(bundleId: v.value('bundleId'))),
      ),
    ],
  ),
];
