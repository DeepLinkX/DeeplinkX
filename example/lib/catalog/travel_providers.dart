import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Local artwork keyed by the same identifiers used by the setup CLI.
const providerAssets = <String, String>{
  'navitime_journey': 'assets/navitime_journey.jpg',
  'transit_journey': 'assets/transit_journey.jpg',
};

/// Maps and travel workflows with editable inputs.
final providerSpecs = <AppSpec>[
  AppSpec(
    id: 'navitime_journey',
    name: 'NAVITIME',
    assetName: providerAssets['navitime_journey']!,
    category: CatalogCategory.maps,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'NavitimeJourney.open()',
        buttonLabel: 'Open NAVITIME',
        runner: OpenAppRunner(NavitimeJourney.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open point',
        apiLabel: 'NavitimeJourney.openPoint(nodeId)',
        buttonLabel: 'Open point',
        fields: const [ActionField(key: 'nodeId', label: 'Node ID', defaultValue: '00006668')],
        runner: AppActionRunner((v) => NavitimeJourney.openPoint(nodeId: v.value('nodeId'))),
      ),
    ],
  ),
  AppSpec(
    id: 'transit_journey',
    name: 'Transit',
    assetName: providerAssets['transit_journey']!,
    category: CatalogCategory.maps,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'TransitJourney.open()',
        buttonLabel: 'Open Transit',
        runner: OpenAppRunner(TransitJourney.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open region',
        apiLabel: 'TransitJourney.openRegion(region)',
        buttonLabel: 'Open region',
        fields: const [ActionField(key: 'region', label: 'Region', defaultValue: 'example')],
        runner: AppActionRunner((v) => TransitJourney.openRegion(region: v.value('region'))),
      ),
    ],
  ),
];
