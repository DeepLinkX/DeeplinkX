import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Local artwork keyed by the same identifiers used by the setup CLI.
const providerAssets = <String, String>{
  'all_trails': 'assets/all_trails.jpg',
  'gaia_gps': 'assets/gaia_gps.jpg',
  'komoot': 'assets/komoot.jpg',
  'strava': 'assets/strava.jpg',
};

/// Maps and travel workflows with editable inputs.
final providerSpecs = <AppSpec>[
  AppSpec(
    id: 'all_trails',
    name: 'AllTrails',
    assetName: providerAssets['all_trails']!,
    category: CatalogCategory.maps,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'AllTrails.open()',
        buttonLabel: 'Open AllTrails',
        runner: OpenAppRunner(AllTrails.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open trail',
        apiLabel: 'AllTrails.openTrail(country, state, trail)',
        buttonLabel: 'Open trail',
        fields: const [
          ActionField(key: 'country', label: 'Country', defaultValue: 'us'),
          ActionField(key: 'state', label: 'State', defaultValue: 'california'),
          ActionField(key: 'trail', label: 'Trail', defaultValue: 'example'),
        ],
        runner: AppActionRunner(
          (v) => AllTrails.openTrail(country: v.value('country'), state: v.value('state'), trail: v.value('trail')),
        ),
      ),
    ],
  ),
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
    id: 'komoot',
    name: 'Komoot',
    assetName: providerAssets['komoot']!,
    category: CatalogCategory.maps,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Komoot.open()',
        buttonLabel: 'Open Komoot',
        runner: OpenAppRunner(Komoot.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open tour',
        apiLabel: 'Komoot.openTour(tourId)',
        buttonLabel: 'Open tour',
        fields: const [ActionField(key: 'tourId', label: 'Tour ID', defaultValue: '123')],
        runner: AppActionRunner((v) => Komoot.openTour(tourId: v.value('tourId'))),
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
