import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Local artwork keyed by the same identifiers used by the setup CLI.
const providerAssets = <String, String>{
  'anardoni': 'assets/anardoni.png',
  'sib_app': 'assets/sib_app.png',
  'sibche': 'assets/sibche.png',
};

/// Stores workflows with editable inputs.
final providerSpecs = <AppSpec>[
  AppSpec(
    id: 'anardoni',
    name: 'Anardoni',
    assetName: providerAssets['anardoni']!,
    category: CatalogCategory.stores,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open store',
        apiLabel: 'Anardoni.open()',
        buttonLabel: 'Open Anardoni',
        runner: OpenAppRunner(Anardoni.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app page',
        apiLabel: 'Anardoni.openAppPage(appId)',
        buttonLabel: 'Open app page',
        fields: const [ActionField(key: 'appId', label: 'App ID', defaultValue: '123')],
        runner: AppActionRunner((v) => Anardoni.openAppPage(appId: v.value('appId'))),
      ),
    ],
  ),
  AppSpec(
    id: 'sib_app',
    name: 'SibApp',
    assetName: providerAssets['sib_app']!,
    category: CatalogCategory.stores,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open store',
        apiLabel: 'SibApp.open()',
        buttonLabel: 'Open SibApp',
        runner: OpenAppRunner(SibApp.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app page',
        apiLabel: 'SibApp.openAppPage(appId)',
        buttonLabel: 'Open app page',
        fields: const [ActionField(key: 'appId', label: 'App ID', defaultValue: '123')],
        runner: AppActionRunner((v) => SibApp.openAppPage(appId: v.value('appId'))),
      ),
    ],
  ),
  AppSpec(
    id: 'sibche',
    name: 'Sibche',
    assetName: providerAssets['sibche']!,
    category: CatalogCategory.stores,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open store',
        apiLabel: 'Sibche.open()',
        buttonLabel: 'Open Sibche',
        runner: OpenAppRunner(Sibche.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app page',
        apiLabel: 'Sibche.openAppPage(appId)',
        buttonLabel: 'Open app page',
        fields: const [ActionField(key: 'appId', label: 'App ID', defaultValue: '123')],
        runner: AppActionRunner((v) => Sibche.openAppPage(appId: v.value('appId'))),
      ),
    ],
  ),
];
