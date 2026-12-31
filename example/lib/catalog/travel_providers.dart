import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Local artwork keyed by the same identifiers used by the setup CLI.
const providerAssets = <String, String>{
  'snapp_passenger': 'assets/snapp_passenger.png',
  'tapsi_passenger': 'assets/tapsi_passenger.png',
};

/// Maps and travel workflows with editable inputs.
final providerSpecs = <AppSpec>[
  AppSpec(
    id: 'snapp_passenger',
    name: 'Snapp',
    assetName: providerAssets['snapp_passenger']!,
    category: CatalogCategory.maps,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'SnappPassenger.open()',
        buttonLabel: 'Open Snapp',
        runner: OpenAppRunner(SnappPassenger.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open ride preview',
        apiLabel: 'SnappPassenger.openRidePreview(link)',
        buttonLabel: 'Open ride preview',
        fields: const [ActionField(key: 'link', label: 'Link', defaultValue: 'https://app.snapp.taxi/ride/example')],
        runner: AppActionRunner((v) => SnappPassenger.openRidePreview(link: Uri.parse(v.value('link')))),
      ),
    ],
  ),
  AppSpec(
    id: 'tapsi_passenger',
    name: 'TAPSI',
    assetName: providerAssets['tapsi_passenger']!,
    category: CatalogCategory.maps,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'TapsiPassenger.open()',
        buttonLabel: 'Open TAPSI',
        runner: OpenAppRunner(TapsiPassenger.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open ride preview',
        apiLabel: 'TapsiPassenger.openRidePreview(link)',
        buttonLabel: 'Open ride preview',
        fields: const [ActionField(key: 'link', label: 'Link', defaultValue: 'https://app.tapsi.cab/ride/example')],
        runner: AppActionRunner((v) => TapsiPassenger.openRidePreview(link: Uri.parse(v.value('link')))),
      ),
    ],
  ),
];
