import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Local artwork keyed by the same identifiers used by the setup CLI.
const providerAssets = <String, String>{
  'fore_flight_route': 'assets/fore_flight_route.jpg',
};

/// Maps and travel workflows with editable inputs.
final providerSpecs = <AppSpec>[
  AppSpec(
    id: 'fore_flight_route',
    name: 'ForeFlight',
    assetName: providerAssets['fore_flight_route']!,
    category: CatalogCategory.maps,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'ForeFlightRoute.open()',
        buttonLabel: 'Open ForeFlight',
        runner: OpenAppRunner(ForeFlightRoute.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Preview',
        apiLabel: 'ForeFlightRoute.preview(departure, arrival, via)',
        buttonLabel: 'Preview',
        fields: const [
          ActionField(key: 'departure', label: 'Departure', defaultValue: 'KLAX'),
          ActionField(key: 'arrival', label: 'Arrival', defaultValue: 'KSFO'),
          ActionField(key: 'via', label: 'Via (comma separated)', optional: true),
        ],
        runner: AppActionRunner(
          (v) => ForeFlightRoute.preview(
            departure: v.value('departure'),
            arrival: v.value('arrival'),
            via: v.value('via').isEmpty
                ? const <String>[]
                : v.value('via').split(',').map((part) => part.trim()).toList(),
          ),
        ),
      ),
    ],
  ),
];
