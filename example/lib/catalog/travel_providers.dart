import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Local artwork keyed by the same identifiers used by the setup CLI.
const providerAssets = <String, String>{
  'arc_gis_navigator': 'assets/arc_gis_navigator.png',
  'field_maps': 'assets/field_maps.jpg',
};

/// Maps and travel workflows with editable inputs.
final providerSpecs = <AppSpec>[
  AppSpec(
    id: 'arc_gis_navigator',
    name: 'ArcGIS Navigator',
    assetName: providerAssets['arc_gis_navigator']!,
    category: CatalogCategory.maps,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'ArcGisNavigator.open()',
        buttonLabel: 'Open ArcGIS Navigator',
        runner: OpenAppRunner(ArcGisNavigator.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Stops',
        apiLabel: 'ArcGisNavigator.stops(points, names)',
        buttonLabel: 'Stops',
        fields: const [
          ActionField(
            key: 'points',
            label: 'Stops (lat,lng separated by semicolons)',
            defaultValue: '35.70,51.40;35.75,51.45',
          ),
          ActionField(key: 'names', label: 'Stop names (comma separated)', optional: true),
        ],
        runner: AppActionRunner(
          (v) => ArcGisNavigator.stops(
            points: v.value('points').split(';').map((point) {
              final pair = point.split(',');
              if (pair.length != 2) {
                throw const FormatException('Expected a coordinate pair');
              }
              return Coordinate(latitude: double.parse(pair.first), longitude: double.parse(pair.last));
            }).toList(),
            names: v.value('names').isEmpty ? null : v.value('names').split(',').map((part) => part.trim()).toList(),
          ),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'field_maps',
    name: 'ArcGIS Field Maps',
    assetName: providerAssets['field_maps']!,
    category: CatalogCategory.maps,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'FieldMaps.open()',
        buttonLabel: 'Open ArcGIS Field Maps',
        runner: OpenAppRunner(FieldMaps.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open map',
        apiLabel: 'FieldMaps.openMap(itemId, search)',
        buttonLabel: 'Open map',
        fields: const [
          ActionField(key: 'itemId', label: 'Item ID', defaultValue: '5dce807aeb5c4b33bce767d278df9c3d'),
          ActionField(key: 'search', label: 'Search', optional: true),
        ],
        runner: AppActionRunner((v) => FieldMaps.openMap(itemId: v.value('itemId'), search: v.optionalValue('search'))),
      ),
    ],
  ),
];
