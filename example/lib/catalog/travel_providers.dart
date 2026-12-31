import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Local artwork keyed by the same identifiers used by the setup CLI.
const providerAssets = <String, String>{
  'lyft_ride': 'assets/lyft_ride.jpg',
  'snapp_passenger': 'assets/snapp_passenger.png',
  'tapsi_passenger': 'assets/tapsi_passenger.png',
  'uber_ride': 'assets/uber_ride.jpg',
};

/// Maps and travel workflows with editable inputs.
final providerSpecs = <AppSpec>[
  AppSpec(
    id: 'lyft_ride',
    name: 'Lyft',
    assetName: providerAssets['lyft_ride']!,
    category: CatalogCategory.maps,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'LyftRide.open()',
        buttonLabel: 'Open Lyft',
        runner: OpenAppRunner(LyftRide.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Preview',
        apiLabel: 'LyftRide.preview(pickup, destination, rideType)',
        buttonLabel: 'Preview',
        fields: const [
          ActionField(key: 'pickupLat', label: 'Pickup latitude', defaultValue: '35.70'),
          ActionField(key: 'pickupLng', label: 'Pickup longitude', defaultValue: '51.40'),
          ActionField(key: 'destinationLat', label: 'Destination latitude', defaultValue: '35.75'),
          ActionField(key: 'destinationLng', label: 'Destination longitude', defaultValue: '51.45'),
          ActionField(key: 'rideType', label: 'Ride type', defaultValue: 'lyft', optional: true),
        ],
        runner: AppActionRunner(
          (v) => LyftRide.preview(
            pickup: v.coordinate('pickupLat', 'pickupLng'),
            destination: v.coordinate('destinationLat', 'destinationLng'),
            rideType: v.value('rideType'),
          ),
        ),
      ),
    ],
  ),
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
  AppSpec(
    id: 'uber_ride',
    name: 'Uber',
    assetName: providerAssets['uber_ride']!,
    category: CatalogCategory.maps,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'UberRide.open()',
        buttonLabel: 'Open Uber',
        runner: OpenAppRunner(UberRide.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Preview',
        apiLabel: 'UberRide.preview(pickup, destination)',
        buttonLabel: 'Preview',
        fields: const [
          ActionField(key: 'pickupLat', label: 'Pickup latitude', defaultValue: '35.70'),
          ActionField(key: 'pickupLng', label: 'Pickup longitude', defaultValue: '51.40'),
          ActionField(key: 'destinationLat', label: 'Destination latitude', defaultValue: '35.75'),
          ActionField(key: 'destinationLng', label: 'Destination longitude', defaultValue: '51.45'),
        ],
        runner: AppActionRunner(
          (v) => UberRide.preview(
            pickup: v.coordinate('pickupLat', 'pickupLng'),
            destination: v.coordinate('destinationLat', 'destinationLng'),
          ),
        ),
      ),
    ],
  ),
];
