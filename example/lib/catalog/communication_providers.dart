import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Local artwork keyed by the same identifiers used by the setup CLI.
const providerAssets = <String, String>{
  'igap': 'assets/igap.png',
  'soroush_plus': 'assets/soroush_plus.png',
};

/// Communication workflows with editable inputs.
final providerSpecs = <AppSpec>[
  AppSpec(
    id: 'igap',
    name: 'iGap',
    assetName: providerAssets['igap']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'IGap.open()',
        buttonLabel: 'Open iGap',
        runner: OpenAppRunner(IGap.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open profile',
        apiLabel: 'IGap.openProfile(username)',
        buttonLabel: 'Open profile',
        fields: const [ActionField(key: 'username', label: 'Username', defaultValue: 'example')],
        runner: AppActionRunner((v) => IGap.openProfile(username: v.value('username'))),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open channel',
        apiLabel: 'IGap.openChannel(username)',
        buttonLabel: 'Open channel',
        fields: const [ActionField(key: 'username', label: 'Username', defaultValue: 'example')],
        runner: AppActionRunner((v) => IGap.openChannel(username: v.value('username'))),
      ),
    ],
  ),
  AppSpec(
    id: 'soroush_plus',
    name: 'Soroush Plus',
    assetName: providerAssets['soroush_plus']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'SoroushPlus.open()',
        buttonLabel: 'Open Soroush Plus',
        runner: OpenAppRunner(SoroushPlus.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open profile',
        apiLabel: 'SoroushPlus.openProfile(username)',
        buttonLabel: 'Open profile',
        fields: const [ActionField(key: 'username', label: 'Username', defaultValue: 'example')],
        runner: AppActionRunner((v) => SoroushPlus.openProfile(username: v.value('username'))),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open channel',
        apiLabel: 'SoroushPlus.openChannel(username)',
        buttonLabel: 'Open channel',
        fields: const [ActionField(key: 'username', label: 'Username', defaultValue: 'example')],
        runner: AppActionRunner((v) => SoroushPlus.openChannel(username: v.value('username'))),
      ),
    ],
  ),
];
