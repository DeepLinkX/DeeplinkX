import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Local artwork keyed by the same identifiers used by the setup CLI.
const providerAssets = <String, String>{
  'trucker_path': 'assets/trucker_path.jpg',
};

/// Maps and travel workflows with editable inputs.
final providerSpecs = <AppSpec>[
  AppSpec(
    id: 'trucker_path',
    name: 'Trucker Path',
    assetName: providerAssets['trucker_path']!,
    category: CatalogCategory.maps,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'TruckerPath.open()',
        buttonLabel: 'Open Trucker Path',
        runner: OpenAppRunner(TruckerPath.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Navigate',
        apiLabel: 'TruckerPath.navigate(confirmed, destination, start, via)',
        buttonLabel: 'Navigate',
        fields: const [
          ActionField(key: 'confirmed', label: 'Type YES to start navigation'),
          ActionField(key: 'destinationLat', label: 'Destination latitude', defaultValue: '35.75'),
          ActionField(key: 'destinationLng', label: 'Destination longitude', defaultValue: '51.45'),
          ActionField(key: 'startLat', label: 'Start latitude', optional: true),
          ActionField(key: 'startLng', label: 'Start longitude', optional: true),
          ActionField(key: 'via', label: 'Stops (lat,lng separated by semicolons)', optional: true),
        ],
        runner: AppActionRunner(
          (v) => TruckerPath.navigate(
            confirmed: v.value('confirmed') == 'YES',
            destination: v.coordinate('destinationLat', 'destinationLng'),
            start: v.value('startLat').isEmpty && v.value('startLng').isEmpty
                ? null
                : v.coordinate('startLat', 'startLng'),
            via: v.value('via').isEmpty
                ? const <Coordinate>[]
                : v.value('via').split(';').map((point) {
                    final pair = point.split(',');
                    if (pair.length != 2) {
                      throw const FormatException('Expected a coordinate pair');
                    }
                    return Coordinate(latitude: double.parse(pair.first), longitude: double.parse(pair.last));
                  }).toList(),
          ),
        ),
      ),
    ],
  ),
];
