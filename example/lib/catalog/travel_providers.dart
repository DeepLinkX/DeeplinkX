import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Local artwork keyed by the same identifiers used by the setup CLI.
const providerAssets = <String, String>{
  'gaia_gps': 'assets/gaia_gps.jpg',
  'strava': 'assets/strava.jpg',
};

/// Maps and travel workflows with editable inputs.
final providerSpecs = <AppSpec>[
  AppSpec(
    id: 'gaia_gps',
    name: 'Gaia GPS',
    assetName: providerAssets['gaia_gps']!,
    category: CatalogCategory.maps,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'GaiaGps.open()',
        buttonLabel: 'Open Gaia GPS',
        runner: OpenAppRunner(GaiaGps.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open public map',
        apiLabel: 'GaiaGps.openPublicMap(shareId)',
        buttonLabel: 'Open public map',
        fields: const [ActionField(key: 'shareId', label: 'Share ID', defaultValue: '123')],
        runner: AppActionRunner((v) => GaiaGps.openPublicMap(shareId: v.value('shareId'))),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open track',
        apiLabel: 'GaiaGps.openTrack(link)',
        buttonLabel: 'Open track',
        fields: const [
          ActionField(key: 'link', label: 'Link', defaultValue: 'https://www.gaiagps.com/public/track123/'),
        ],
        runner: AppActionRunner((v) => GaiaGps.openTrack(link: Uri.parse(v.value('link')))),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open waypoint',
        apiLabel: 'GaiaGps.openWaypoint(link)',
        buttonLabel: 'Open waypoint',
        fields: const [
          ActionField(key: 'link', label: 'Link', defaultValue: 'https://www.gaiagps.com/public/point456/'),
        ],
        runner: AppActionRunner((v) => GaiaGps.openWaypoint(link: Uri.parse(v.value('link')))),
      ),
    ],
  ),
  AppSpec(
    id: 'strava',
    name: 'Strava',
    assetName: providerAssets['strava']!,
    category: CatalogCategory.maps,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Strava.open()',
        buttonLabel: 'Open Strava',
        runner: OpenAppRunner(Strava.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open route',
        apiLabel: 'Strava.openRoute(routeId)',
        buttonLabel: 'Open route',
        fields: const [ActionField(key: 'routeId', label: 'Route ID', defaultValue: '123')],
        runner: AppActionRunner((v) => Strava.openRoute(routeId: v.value('routeId'))),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open activity',
        apiLabel: 'Strava.openActivity(activityId)',
        buttonLabel: 'Open activity',
        fields: const [ActionField(key: 'activityId', label: 'Activity ID', defaultValue: '123')],
        runner: AppActionRunner((v) => Strava.openActivity(activityId: v.value('activityId'))),
      ),
    ],
  ),
];
