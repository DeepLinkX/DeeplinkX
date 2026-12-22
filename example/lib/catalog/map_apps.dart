import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

ActionField _latField({required String value, String key = 'lat', String label = 'Latitude'}) =>
    ActionField(key: key, label: label, defaultValue: value, validator: FieldValidator.latitude);

ActionField _lngField({required String value, String key = 'lng', String label = 'Longitude'}) =>
    ActionField(key: key, label: label, defaultValue: value, validator: FieldValidator.longitude);

const List<ActionField> _originFields = [
  ActionField(
    key: 'originLat',
    label: 'Origin latitude (optional)',
    optional: true,
    validator: FieldValidator.latitude,
  ),
  ActionField(
    key: 'originLng',
    label: 'Origin longitude (optional)',
    optional: true,
    validator: FieldValidator.longitude,
  ),
];

const ActionField _tencentKeyField = ActionField(
  key: 'referer',
  label: 'Tencent developer key',
  defaultValue: 'YOUR_TENCENT_MAPS_KEY',
);

const NaverMapLaunchParams _naverMapLaunchParams = NaverMapLaunchParams(
  androidAppName: 'io.github.deeplinkx.demo',
  iosAppName: 'com.example.deeplinkXExample',
);

String? _validateOrigin(ActionValues values) => validateOptionalPair(values, 'originLat', 'originLng', 'origin');

String? _validateTencentMarker(ActionValues values) {
  final hasTitle = values.optionalValue('title') != null;
  final hasAddress = values.optionalValue('address') != null;
  if (hasTitle != hasAddress) {
    return 'Enter both marker title and address, or leave both empty.';
  }
  return null;
}

String? _validateTencentCenter(ActionValues values) => validateOptionalPair(values, 'centerLat', 'centerLng', 'center');

/// Maps and navigation apps shown in the example gallery.
final List<AppSpec> mapApps = [
  AppSpec(
    id: 'google_maps',
    name: 'Google Maps',
    assetName: 'assets/google_maps.png',
    category: CatalogCategory.maps,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'GoogleMaps.open()',
        buttonLabel: 'Open Google Maps',
        runner: OpenAppRunner(GoogleMaps.open),
      ),
      ActionSpec(
        icon: Icons.map_rounded,
        title: 'View map',
        apiLabel: 'GoogleMaps.view(coordinate)',
        buttonLabel: 'View location',
        fields: [
          _latField(value: '37.7749'),
          _lngField(value: '-122.4194'),
        ],
        runner: AppActionRunner(
          (v) => GoogleMaps.view(coordinate: v.coordinate('lat', 'lng')),
        ),
      ),
      ActionSpec(
        icon: Icons.search_rounded,
        title: 'Search location',
        apiLabel: 'GoogleMaps.search(query)',
        buttonLabel: 'Search',
        fields: const [ActionField(key: 'query', label: 'Query', defaultValue: 'coffee near me')],
        runner: AppActionRunner(
          (v) => GoogleMaps.search(query: v.value('query')),
        ),
      ),
      ActionSpec(
        icon: Icons.signpost_rounded,
        title: 'Directions',
        apiLabel: 'GoogleMaps.directions(destination, origin)',
        buttonLabel: 'Get directions',
        fields: const [
          ActionField(key: 'destination', label: 'Destination', defaultValue: 'Eiffel Tower, Paris'),
          ActionField(key: 'origin', label: 'Origin (optional)', optional: true),
        ],
        runner: AppActionRunner(
          (v) => GoogleMaps.directions(
            destination: v.value('destination'),
            origin: v.optionalValue('origin'),
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.near_me_rounded,
        title: 'Directions with coordinates',
        apiLabel: 'GoogleMaps.directionsWithCoords(destination, origin)',
        buttonLabel: 'Navigate',
        fields: [
          _latField(value: '37.7749'),
          _lngField(value: '-122.4194'),
          ..._originFields,
        ],
        validate: _validateOrigin,
        runner: AppActionRunner(
          (v) => GoogleMaps.directionsWithCoords(
            destination: v.coordinate('lat', 'lng'),
            origin: v.optionalCoordinate('originLat', 'originLng'),
          ),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'amap',
    name: 'Amap',
    assetName: 'assets/amap.png',
    category: CatalogCategory.maps,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Amap.open()',
        buttonLabel: 'Open Amap',
        runner: OpenAppRunner(Amap.open),
      ),
      ActionSpec(
        icon: Icons.my_location_rounded,
        title: 'My location',
        apiLabel: 'Amap.myLocation()',
        buttonLabel: 'Show my location',
        runner: AppActionRunner(
          (v) => Amap.myLocation(),
        ),
      ),
      ActionSpec(
        icon: Icons.map_rounded,
        title: 'View map',
        apiLabel: 'Amap.view(coordinate, title)',
        buttonLabel: 'View location',
        fields: [
          _latField(value: '39.98848272'),
          _lngField(value: '116.47560823'),
          const ActionField(key: 'title', label: 'Title (optional)', defaultValue: 'Amap HQ', optional: true),
        ],
        runner: AppActionRunner(
          (v) => Amap.view(
            coordinate: v.coordinate('lat', 'lng'),
            title: v.optionalValue('title'),
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.search_rounded,
        title: 'Search',
        apiLabel: 'Amap.search(query)',
        buttonLabel: 'Search',
        fields: const [ActionField(key: 'query', label: 'Query', defaultValue: 'bank|fuel')],
        runner: AppActionRunner(
          (v) => Amap.search(query: v.value('query')),
        ),
      ),
      ActionSpec(
        icon: Icons.signpost_rounded,
        title: 'Directions',
        apiLabel: 'Amap.directions(destination)',
        buttonLabel: 'Get directions',
        fields: const [ActionField(key: 'destination', label: 'Destination', defaultValue: 'Amap HQ')],
        runner: AppActionRunner(
          (v) => Amap.directions(destination: v.value('destination')),
        ),
      ),
      ActionSpec(
        icon: Icons.near_me_rounded,
        title: 'Directions with coordinates',
        apiLabel: 'Amap.directionsWithCoords(destination, origin)',
        buttonLabel: 'Navigate',
        fields: [
          _latField(value: '39.98848272'),
          _lngField(value: '116.47560823'),
          ..._originFields,
        ],
        validate: _validateOrigin,
        runner: AppActionRunner(
          (v) => Amap.directionsWithCoords(
            destination: v.coordinate('lat', 'lng'),
            origin: v.optionalCoordinate('originLat', 'originLng'),
          ),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'baidu_maps',
    name: 'Baidu Maps',
    assetName: 'assets/baidu_maps.png',
    category: CatalogCategory.maps,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'BaiduMaps.open()',
        buttonLabel: 'Open Baidu Maps',
        runner: OpenAppRunner(BaiduMaps.open),
      ),
      ActionSpec(
        icon: Icons.location_on_rounded,
        title: 'View map',
        apiLabel: 'BaiduMaps.view(coordinate, title)',
        buttonLabel: 'View location',
        fields: [
          _latField(value: '39.915'),
          _lngField(value: '116.404'),
          const ActionField(key: 'title', label: 'Title (optional)', defaultValue: 'Tiananmen', optional: true),
        ],
        runner: AppActionRunner(
          (v) => BaiduMaps.view(
            coordinate: v.coordinate('lat', 'lng'),
            title: v.optionalValue('title'),
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.search_rounded,
        title: 'Search',
        apiLabel: 'BaiduMaps.search(query, region)',
        buttonLabel: 'Search',
        fields: const [
          ActionField(key: 'query', label: 'Query', defaultValue: 'coffee'),
          ActionField(key: 'region', label: 'Region (optional)', defaultValue: 'Beijing', optional: true),
        ],
        runner: AppActionRunner(
          (v) => BaiduMaps.search(
            query: v.value('query'),
            region: v.optionalValue('region'),
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.travel_explore_rounded,
        title: 'Nearby search',
        apiLabel: 'BaiduMaps.nearbySearch(query, center)',
        buttonLabel: 'Search nearby',
        fields: [
          const ActionField(key: 'query', label: 'Query', defaultValue: 'coffee'),
          _latField(key: 'centerLat', label: 'Center latitude', value: '39.915'),
          _lngField(key: 'centerLng', label: 'Center longitude', value: '116.404'),
        ],
        runner: AppActionRunner(
          (v) => BaiduMaps.nearbySearch(
            query: v.value('query'),
            center: v.coordinate('centerLat', 'centerLng'),
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.route_rounded,
        title: 'Transit line',
        apiLabel: 'BaiduMaps.line(name, region)',
        buttonLabel: 'Show line',
        fields: const [
          ActionField(key: 'name', label: 'Line name', defaultValue: 'Line 1'),
          ActionField(key: 'region', label: 'Region (optional)', defaultValue: 'Beijing', optional: true),
        ],
        runner: AppActionRunner(
          (v) => BaiduMaps.line(
            name: v.value('name'),
            region: v.optionalValue('region'),
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.signpost_rounded,
        title: 'Directions',
        apiLabel: 'BaiduMaps.directions(destination, origin)',
        buttonLabel: 'Get directions',
        fields: const [
          ActionField(key: 'destination', label: 'Destination', defaultValue: 'Tiananmen'),
          ActionField(
            key: 'origin',
            label: 'Origin (optional)',
            defaultValue: 'Beijing Railway Station',
            optional: true,
          ),
        ],
        runner: AppActionRunner(
          (v) => BaiduMaps.directions(
            destination: v.value('destination'),
            origin: v.optionalValue('origin'),
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.near_me_rounded,
        title: 'Directions with coordinates',
        apiLabel: 'BaiduMaps.directionsWithCoords(destination, origin)',
        buttonLabel: 'Navigate',
        fields: [
          _latField(value: '39.915'),
          _lngField(value: '116.404'),
          ..._originFields,
        ],
        validate: _validateOrigin,
        runner: AppActionRunner(
          (v) => BaiduMaps.directionsWithCoords(
            destination: v.coordinate('lat', 'lng'),
            origin: v.optionalCoordinate('originLat', 'originLng'),
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.navigation_rounded,
        title: 'Navigation',
        apiLabel: 'BaiduMaps.navigate(destination)',
        buttonLabel: 'Start navigation',
        fields: [
          _latField(value: '39.915'),
          _lngField(value: '116.404'),
        ],
        runner: AppActionRunner(
          (v) => BaiduMaps.navigate(destination: v.coordinate('lat', 'lng')),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'naver_map',
    name: 'NAVER Map',
    assetName: 'assets/naver_map.png',
    category: CatalogCategory.maps,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'NaverMap.open()',
        buttonLabel: 'Open NAVER Map',
        runner: OpenAppRunner(NaverMap.open),
      ),
      ActionSpec(
        icon: Icons.location_on_rounded,
        title: 'View map',
        apiLabel: 'NaverMap.view(coordinate, title, launchParams)',
        buttonLabel: 'View location',
        fields: [
          _latField(value: '37.5209436'),
          _lngField(value: '127.1230074'),
          const ActionField(key: 'title', label: 'Title (optional)', defaultValue: 'Olympic Park', optional: true),
        ],
        runner: AppActionRunner(
          (v) => NaverMap.view(
            coordinate: v.coordinate('lat', 'lng'),
            title: v.optionalValue('title'),
            launchParams: _naverMapLaunchParams,
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.search_rounded,
        title: 'Search',
        apiLabel: 'NaverMap.search(query, launchParams)',
        buttonLabel: 'Search',
        fields: const [ActionField(key: 'query', label: 'Query', defaultValue: 'Gangnam Station')],
        runner: AppActionRunner(
          (v) => NaverMap.search(
            query: v.value('query'),
            launchParams: _naverMapLaunchParams,
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.directions_bus_rounded,
        title: 'Bus search',
        apiLabel: 'NaverMap.busSearch(query, launchParams)',
        buttonLabel: 'Search buses',
        fields: const [ActionField(key: 'query', label: 'Bus number', defaultValue: '222')],
        runner: AppActionRunner(
          (v) => NaverMap.busSearch(
            query: v.value('query'),
            launchParams: _naverMapLaunchParams,
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.route_rounded,
        title: 'Directions with coordinates',
        apiLabel: 'NaverMap.directionsWithCoords(destination, origin, launchParams)',
        buttonLabel: 'Get directions',
        fields: [
          _latField(value: '37.5209436'),
          _lngField(value: '127.1230074'),
          ..._originFields,
        ],
        validate: _validateOrigin,
        runner: AppActionRunner(
          (v) => NaverMap.directionsWithCoords(
            destination: v.coordinate('lat', 'lng'),
            origin: v.optionalCoordinate('originLat', 'originLng'),
            launchParams: _naverMapLaunchParams,
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.navigation_rounded,
        title: 'Navigation',
        apiLabel: 'NaverMap.navigate(destination, launchParams)',
        buttonLabel: 'Start navigation',
        fields: [
          _latField(value: '37.5209436'),
          _lngField(value: '127.1230074'),
        ],
        runner: AppActionRunner(
          (v) => NaverMap.navigate(
            destination: v.coordinate('lat', 'lng'),
            launchParams: _naverMapLaunchParams,
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.health_and_safety_rounded,
        title: 'Safe driving',
        apiLabel: 'NaverMap.safeDriving(launchParams)',
        buttonLabel: 'Start safe driving',
        runner: AppActionRunner(
          (_) => NaverMap.safeDriving(launchParams: _naverMapLaunchParams),
        ),
      ),
    ],
  ),
  AppSpec(
    id: '2gis',
    name: '2GIS',
    assetName: 'assets/2gis.png',
    category: CatalogCategory.maps,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'TwoGis.open()',
        buttonLabel: 'Open 2GIS',
        runner: OpenAppRunner(TwoGis.open),
      ),
      ActionSpec(
        icon: Icons.map_rounded,
        title: 'View map',
        apiLabel: 'TwoGis.view(coordinate)',
        buttonLabel: 'View location',
        fields: [
          _latField(value: '55.76009'),
          _lngField(value: '37.648801'),
        ],
        runner: AppActionRunner(
          (v) => TwoGis.view(coordinate: v.coordinate('lat', 'lng')),
        ),
      ),
      ActionSpec(
        icon: Icons.near_me_rounded,
        title: 'Directions with coordinates',
        apiLabel: 'TwoGis.directionsWithCoords(destination, origin)',
        buttonLabel: 'Navigate',
        fields: [
          _latField(value: '55.76009'),
          _lngField(value: '37.648801'),
          ..._originFields,
        ],
        validate: _validateOrigin,
        runner: AppActionRunner(
          (v) => TwoGis.directionsWithCoords(
            destination: v.coordinate('lat', 'lng'),
            origin: v.optionalCoordinate('originLat', 'originLng'),
          ),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'waze',
    name: 'Waze',
    assetName: 'assets/waze.png',
    category: CatalogCategory.maps,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Waze.open()',
        buttonLabel: 'Open Waze',
        runner: OpenAppRunner(Waze.open),
      ),
      ActionSpec(
        icon: Icons.map_rounded,
        title: 'View map',
        apiLabel: 'Waze.view(coordinate)',
        buttonLabel: 'View location',
        fields: [
          _latField(value: '45.6906304'),
          _lngField(value: '-120.810983'),
        ],
        runner: AppActionRunner(
          (v) => Waze.view(coordinate: v.coordinate('lat', 'lng')),
        ),
      ),
      ActionSpec(
        icon: Icons.search_rounded,
        title: 'Search',
        apiLabel: 'Waze.search(query)',
        buttonLabel: 'Search',
        fields: const [ActionField(key: 'query', label: 'Query', defaultValue: '66 Acacia Avenue')],
        runner: AppActionRunner(
          (v) => Waze.search(query: v.value('query')),
        ),
      ),
      ActionSpec(
        icon: Icons.signpost_rounded,
        title: 'Directions',
        apiLabel: 'Waze.directions(destination)',
        buttonLabel: 'Get directions',
        fields: const [ActionField(key: 'destination', label: 'Destination', defaultValue: '66 Acacia Avenue')],
        runner: AppActionRunner(
          (v) => Waze.directions(destination: v.value('destination')),
        ),
      ),
      ActionSpec(
        icon: Icons.near_me_rounded,
        title: 'Directions with coordinates',
        apiLabel: 'Waze.directionsWithCoords(destination)',
        buttonLabel: 'Navigate',
        fields: [
          _latField(value: '45.6906304'),
          _lngField(value: '-120.810983'),
        ],
        runner: AppActionRunner(
          (v) => Waze.directionsWithCoords(destination: v.coordinate('lat', 'lng')),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'apple_maps',
    name: 'Apple Maps',
    assetName: 'assets/apple_maps.png',
    category: CatalogCategory.maps,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'AppleMaps.open()',
        buttonLabel: 'Open Apple Maps',
        runner: OpenAppRunner(AppleMaps.open),
      ),
      ActionSpec(
        icon: Icons.map_rounded,
        title: 'View map',
        apiLabel: 'AppleMaps.view(coordinate)',
        buttonLabel: 'View location',
        fields: [
          _latField(value: '37.3349'),
          _lngField(value: '-122.0090'),
        ],
        runner: AppActionRunner(
          (v) => AppleMaps.view(coordinate: v.coordinate('lat', 'lng')),
        ),
      ),
      ActionSpec(
        icon: Icons.search_rounded,
        title: 'Search location',
        apiLabel: 'AppleMaps.search(query)',
        buttonLabel: 'Search',
        fields: const [ActionField(key: 'query', label: 'Query', defaultValue: 'Apple Park')],
        runner: AppActionRunner(
          (v) => AppleMaps.search(query: v.value('query')),
        ),
      ),
      ActionSpec(
        icon: Icons.signpost_rounded,
        title: 'Directions',
        apiLabel: 'AppleMaps.directions(destination, origin)',
        buttonLabel: 'Get directions',
        fields: const [
          ActionField(key: 'destination', label: 'Destination', defaultValue: 'San Jose'),
          ActionField(key: 'origin', label: 'Origin (optional)', defaultValue: 'Cupertino', optional: true),
        ],
        runner: AppActionRunner(
          (v) => AppleMaps.directions(
            destination: v.value('destination'),
            origin: v.optionalValue('origin'),
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.near_me_rounded,
        title: 'Directions with coordinates',
        apiLabel: 'AppleMaps.directionsWithCoords(destination, origin)',
        buttonLabel: 'Navigate',
        fields: [
          _latField(value: '37.3349'),
          _lngField(value: '-122.0090'),
          ..._originFields,
        ],
        validate: _validateOrigin,
        runner: AppActionRunner(
          (v) => AppleMaps.directionsWithCoords(
            destination: v.coordinate('lat', 'lng'),
            origin: v.optionalCoordinate('originLat', 'originLng'),
          ),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'sygic',
    name: 'Sygic',
    assetName: 'assets/sygic.png',
    category: CatalogCategory.maps,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Sygic.open()',
        buttonLabel: 'Open Sygic',
        runner: OpenAppRunner(Sygic.open),
      ),
      ActionSpec(
        icon: Icons.map_rounded,
        title: 'View map',
        apiLabel: 'Sygic.view(coordinate)',
        buttonLabel: 'View location',
        fields: [
          _latField(value: '48.1486'),
          _lngField(value: '17.1077'),
        ],
        runner: AppActionRunner(
          (v) => Sygic.view(coordinate: v.coordinate('lat', 'lng')),
        ),
      ),
      ActionSpec(
        icon: Icons.near_me_rounded,
        title: 'Directions with coordinates',
        apiLabel: 'Sygic.directionsWithCoords(destination)',
        buttonLabel: 'Navigate',
        fields: [
          _latField(value: '48.1486'),
          _lngField(value: '17.1077'),
        ],
        runner: AppActionRunner(
          (v) => Sygic.directionsWithCoords(destination: v.coordinate('lat', 'lng')),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'sygic_truck',
    name: 'Sygic Truck',
    assetName: 'assets/sygic_truck.png',
    category: CatalogCategory.maps,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'SygicTruck.open()',
        buttonLabel: 'Open Sygic Truck',
        runner: OpenAppRunner(SygicTruck.open),
      ),
      ActionSpec(
        icon: Icons.map_rounded,
        title: 'View map',
        apiLabel: 'SygicTruck.view(coordinate)',
        buttonLabel: 'View location',
        fields: [
          _latField(value: '48.1486'),
          _lngField(value: '17.1077'),
        ],
        runner: AppActionRunner(
          (v) => SygicTruck.view(coordinate: v.coordinate('lat', 'lng')),
        ),
      ),
      ActionSpec(
        icon: Icons.near_me_rounded,
        title: 'Directions with coordinates',
        apiLabel: 'SygicTruck.directionsWithCoords(destination)',
        buttonLabel: 'Navigate',
        fields: [
          _latField(value: '48.1486'),
          _lngField(value: '17.1077'),
        ],
        runner: AppActionRunner(
          (v) => SygicTruck.directionsWithCoords(
            destination: v.coordinate('lat', 'lng'),
          ),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'copilot',
    name: 'CoPilot',
    assetName: 'assets/copilot.png',
    category: CatalogCategory.maps,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Copilot.open()',
        buttonLabel: 'Open CoPilot',
        runner: OpenAppRunner(Copilot.open),
      ),
      ActionSpec(
        icon: Icons.map_rounded,
        title: 'View map',
        apiLabel: 'Copilot.view(coordinate, title)',
        buttonLabel: 'View location',
        fields: [
          _latField(value: '52.5163'),
          _lngField(value: '13.3777'),
          const ActionField(key: 'title', label: 'Title (optional)', optional: true, defaultValue: 'Fleet Yard'),
        ],
        runner: AppActionRunner(
          (v) => Copilot.view(
            coordinate: v.coordinate('lat', 'lng'),
            title: v.optionalValue('title'),
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.near_me_rounded,
        title: 'Directions with coordinates',
        apiLabel: 'Copilot.directionsWithCoords(destination, destinationTitle)',
        buttonLabel: 'Navigate',
        fields: [
          _latField(value: '52.5163'),
          _lngField(value: '13.3777'),
          const ActionField(
            key: 'destinationTitle',
            label: 'Destination title (optional)',
            optional: true,
            defaultValue: 'Warehouse',
          ),
        ],
        runner: AppActionRunner(
          (v) => Copilot.directionsWithCoords(
            destination: v.coordinate('lat', 'lng'),
            destinationTitle: v.optionalValue('destinationTitle'),
          ),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'tomtom_go_fleet',
    name: 'TomTom GO Fleet',
    assetName: 'assets/tomtom_go_fleet.png',
    category: CatalogCategory.maps,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'TomTomGoFleet.open()',
        buttonLabel: 'Open TomTom GO Fleet',
        runner: OpenAppRunner(
          TomTomGoFleet.open,
        ),
      ),
      ActionSpec(
        icon: Icons.map_rounded,
        title: 'View map',
        apiLabel: 'TomTomGoFleet.view(coordinate)',
        buttonLabel: 'View location',
        fields: [
          _latField(value: '52.5163'),
          _lngField(value: '13.3777'),
        ],
        runner: AppActionRunner(
          (v) => TomTomGoFleet.view(coordinate: v.coordinate('lat', 'lng')),
        ),
      ),
      ActionSpec(
        icon: Icons.near_me_rounded,
        title: 'Directions with coordinates',
        apiLabel: 'TomTomGoFleet.directionsWithCoords(destination)',
        buttonLabel: 'Navigate',
        fields: [
          _latField(value: '52.5163'),
          _lngField(value: '13.3777'),
        ],
        runner: AppActionRunner(
          (v) => TomTomGoFleet.directionsWithCoords(
            destination: v.coordinate('lat', 'lng'),
          ),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'tomtom_go_expert',
    name: 'TomTom GO Expert',
    assetName: 'assets/tomtom_go_expert.png',
    category: CatalogCategory.maps,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'TomTomGoExpert.open()',
        buttonLabel: 'Open TomTom GO Expert',
        runner: OpenAppRunner(
          TomTomGoExpert.open,
        ),
      ),
      ActionSpec(
        icon: Icons.map_rounded,
        title: 'View map',
        apiLabel: 'TomTomGoExpert.view(coordinate, title)',
        buttonLabel: 'Try proposed view link',
        fields: [
          _latField(value: '52.5163'),
          _lngField(value: '13.3777'),
          const ActionField(
            key: 'title',
            label: 'Title (Android only)',
            optional: true,
            defaultValue: 'Brandenburg Gate',
          ),
        ],
        runner: AppActionRunner(
          (v) => TomTomGoExpert.view(
            coordinate: v.coordinate('lat', 'lng'),
            title: v.optionalValue('title'),
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.near_me_rounded,
        title: 'Directions with coordinates',
        apiLabel: 'TomTomGoExpert.directionsWithCoords(destination)',
        buttonLabel: 'Try proposed navigation link',
        fields: [
          _latField(value: '52.5163'),
          _lngField(value: '13.3777'),
        ],
        runner: AppActionRunner(
          (v) => TomTomGoExpert.directionsWithCoords(
            destination: v.coordinate('lat', 'lng'),
          ),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'moovit',
    name: 'Moovit',
    assetName: 'assets/moovit.png',
    category: CatalogCategory.maps,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Moovit.open()',
        buttonLabel: 'Open Moovit',
        runner: OpenAppRunner(Moovit.open),
      ),
      ActionSpec(
        icon: Icons.map_rounded,
        title: 'View map',
        apiLabel: 'Moovit.view(coordinate)',
        buttonLabel: 'View location',
        fields: [
          _latField(value: '40.7128'),
          _lngField(value: '-74.0060'),
        ],
        runner: AppActionRunner(
          (v) => Moovit.view(coordinate: v.coordinate('lat', 'lng')),
        ),
      ),
      ActionSpec(
        icon: Icons.near_me_rounded,
        title: 'Directions with coordinates',
        apiLabel: 'Moovit.directionsWithCoords(destination, origin)',
        buttonLabel: 'Navigate',
        fields: [
          _latField(value: '40.7527'),
          _lngField(value: '-73.9772'),
          ..._originFields,
        ],
        validate: _validateOrigin,
        runner: AppActionRunner(
          (v) => Moovit.directionsWithCoords(
            destination: v.coordinate('lat', 'lng'),
            origin: v.optionalCoordinate('originLat', 'originLng'),
          ),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'neshan',
    name: 'Neshan',
    assetName: 'assets/neshan.png',
    category: CatalogCategory.maps,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Neshan.open()',
        buttonLabel: 'Open Neshan',
        runner: OpenAppRunner(Neshan.open),
      ),
      ActionSpec(
        icon: Icons.map_rounded,
        title: 'View map',
        apiLabel: 'Neshan.view(coordinate)',
        buttonLabel: 'View location',
        fields: [
          _latField(value: '35.6892'),
          _lngField(value: '51.3890'),
        ],
        runner: AppActionRunner(
          (v) => Neshan.view(coordinate: v.coordinate('lat', 'lng')),
        ),
      ),
      ActionSpec(
        icon: Icons.near_me_rounded,
        title: 'Directions with coordinates',
        apiLabel: 'Neshan.directionsWithCoords(destination, origin)',
        buttonLabel: 'Navigate',
        fields: [
          _latField(value: '35.7000'),
          _lngField(value: '51.4000'),
          ..._originFields,
        ],
        validate: _validateOrigin,
        runner: AppActionRunner(
          (v) => Neshan.directionsWithCoords(
            destination: v.coordinate('lat', 'lng'),
            origin: v.optionalCoordinate('originLat', 'originLng'),
          ),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'yandex_maps',
    name: 'Yandex Maps',
    assetName: 'assets/yandex_maps.png',
    category: CatalogCategory.maps,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'YandexMaps.open()',
        buttonLabel: 'Open Yandex Maps',
        runner: OpenAppRunner(YandexMaps.open),
      ),
      ActionSpec(
        icon: Icons.public_rounded,
        title: 'Open map',
        apiLabel: 'YandexMaps.openMap()',
        buttonLabel: 'Open map',
        runner: AppActionRunner(
          (v) => YandexMaps.openMap(),
        ),
      ),
      ActionSpec(
        icon: Icons.map_rounded,
        title: 'View map',
        apiLabel: 'YandexMaps.view(coordinate)',
        buttonLabel: 'View location',
        fields: [
          _latField(value: '55.7558'),
          _lngField(value: '37.6173'),
        ],
        runner: AppActionRunner(
          (v) => YandexMaps.view(coordinate: v.coordinate('lat', 'lng')),
        ),
      ),
      ActionSpec(
        icon: Icons.search_rounded,
        title: 'Search',
        apiLabel: 'YandexMaps.search(query)',
        buttonLabel: 'Search',
        fields: const [ActionField(key: 'query', label: 'Query', defaultValue: 'cafe with wi-fi')],
        runner: AppActionRunner(
          (v) => YandexMaps.search(query: v.value('query')),
        ),
      ),
      ActionSpec(
        icon: Icons.storefront_rounded,
        title: 'Organization card',
        apiLabel: 'YandexMaps.organization(objectId)',
        buttonLabel: 'Open card',
        fields: const [ActionField(key: 'objectId', label: 'Organization ID', defaultValue: '1221676748')],
        runner: AppActionRunner(
          (v) => YandexMaps.organization(objectId: v.value('objectId')),
        ),
      ),
      ActionSpec(
        icon: Icons.not_listed_location_rounded,
        title: 'What is here',
        apiLabel: 'YandexMaps.whatIsHere(coordinate)',
        buttonLabel: 'What is here',
        fields: [
          _latField(value: '55.7558'),
          _lngField(value: '37.6173'),
        ],
        runner: AppActionRunner(
          (v) => YandexMaps.whatIsHere(coordinate: v.coordinate('lat', 'lng')),
        ),
      ),
      ActionSpec(
        icon: Icons.near_me_rounded,
        title: 'Directions with coordinates',
        apiLabel: 'YandexMaps.directionsWithCoords(destination, origin)',
        buttonLabel: 'Navigate',
        fields: [
          _latField(value: '55.7558'),
          _lngField(value: '37.6173'),
          ..._originFields,
        ],
        validate: _validateOrigin,
        runner: AppActionRunner(
          (v) => YandexMaps.directionsWithCoords(
            destination: v.coordinate('lat', 'lng'),
            origin: v.optionalCoordinate('originLat', 'originLng'),
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.panorama_rounded,
        title: 'Panorama',
        apiLabel: 'YandexMaps.panorama(coordinate)',
        buttonLabel: 'Open panorama',
        fields: [
          _latField(value: '55.7558'),
          _lngField(value: '37.6173'),
        ],
        runner: AppActionRunner(
          (v) => YandexMaps.panorama(coordinate: v.coordinate('lat', 'lng')),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'yandex_navigator',
    name: 'Yandex Navigator',
    assetName: 'assets/yandex_navigator.png',
    category: CatalogCategory.maps,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'YandexNavigator.open()',
        buttonLabel: 'Open Yandex Navigator',
        runner: OpenAppRunner(
          YandexNavigator.open,
        ),
      ),
      ActionSpec(
        icon: Icons.map_rounded,
        title: 'View map',
        apiLabel: 'YandexNavigator.view(coordinate)',
        buttonLabel: 'View location',
        fields: [
          _latField(value: '55.753716'),
          _lngField(value: '37.619902'),
        ],
        runner: AppActionRunner(
          (v) => YandexNavigator.view(coordinate: v.coordinate('lat', 'lng')),
        ),
      ),
      ActionSpec(
        icon: Icons.search_rounded,
        title: 'Search',
        apiLabel: 'YandexNavigator.search(query)',
        buttonLabel: 'Search',
        fields: const [ActionField(key: 'query', label: 'Query', defaultValue: 'gas station')],
        runner: AppActionRunner(
          (v) => YandexNavigator.search(query: v.value('query')),
        ),
      ),
      ActionSpec(
        icon: Icons.near_me_rounded,
        title: 'Directions with coordinates',
        apiLabel: 'YandexNavigator.directionsWithCoords(destination, origin)',
        buttonLabel: 'Navigate',
        fields: [
          _latField(value: '55.76009'),
          _lngField(value: '37.648801'),
          ..._originFields,
        ],
        validate: _validateOrigin,
        runner: AppActionRunner(
          (v) => YandexNavigator.directionsWithCoords(
            destination: v.coordinate('lat', 'lng'),
            origin: v.optionalCoordinate('originLat', 'originLng'),
          ),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'tencent_maps',
    name: 'Tencent Maps',
    assetName: 'assets/tencent_maps.png',
    category: CatalogCategory.maps,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'TencentMaps.open()',
        buttonLabel: 'Open Tencent Maps',
        runner: OpenAppRunner(TencentMaps.open),
      ),
      ActionSpec(
        icon: Icons.location_on_rounded,
        title: 'View map',
        apiLabel: 'TencentMaps.view(coordinate, referer)',
        buttonLabel: 'View location',
        fields: [
          _latField(value: '39.867192'),
          _lngField(value: '116.493187'),
          _tencentKeyField,
          const ActionField(
            key: 'title',
            label: 'Marker title (optional)',
            defaultValue: 'Tencent Office',
            optional: true,
          ),
          const ActionField(
            key: 'address',
            label: 'Marker address (optional)',
            defaultValue: 'Beijing',
            optional: true,
          ),
        ],
        validate: _validateTencentMarker,
        runner: AppActionRunner(
          (v) => TencentMaps.view(
            coordinate: v.coordinate('lat', 'lng'),
            title: v.optionalValue('title'),
            address: v.optionalValue('address'),
            referer: v.value('referer'),
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.search_rounded,
        title: 'Search',
        apiLabel: 'TencentMaps.search(query, referer)',
        buttonLabel: 'Search',
        fields: const [
          ActionField(key: 'query', label: 'Query', defaultValue: 'coffee'),
          ActionField(key: 'region', label: 'Region (optional)', defaultValue: 'Beijing', optional: true),
          _tencentKeyField,
        ],
        runner: AppActionRunner(
          (v) => TencentMaps.search(
            query: v.value('query'),
            region: v.optionalValue('region'),
            referer: v.value('referer'),
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.travel_explore_rounded,
        title: 'Nearby search',
        apiLabel: 'TencentMaps.nearbySearch(query, referer)',
        buttonLabel: 'Search nearby',
        fields: [
          const ActionField(key: 'query', label: 'Query', defaultValue: 'restaurant'),
          const ActionField(
            key: 'centerLat',
            label: 'Center latitude (optional)',
            optional: true,
            validator: FieldValidator.latitude,
          ),
          const ActionField(
            key: 'centerLng',
            label: 'Center longitude (optional)',
            optional: true,
            validator: FieldValidator.longitude,
          ),
          _tencentKeyField,
        ],
        validate: _validateTencentCenter,
        runner: AppActionRunner(
          (v) => TencentMaps.nearbySearch(
            query: v.value('query'),
            center: v.optionalCoordinate('centerLat', 'centerLng'),
            referer: v.value('referer'),
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.near_me_rounded,
        title: 'Directions with coordinates',
        apiLabel: 'TencentMaps.directionsWithCoords(destination, referer)',
        buttonLabel: 'Navigate',
        fields: [
          _latField(value: '39.867192'),
          _lngField(value: '116.493187'),
          ..._originFields,
          const ActionField(
            key: 'destinationTitle',
            label: 'Destination title (optional)',
            defaultValue: 'Tencent Office',
            optional: true,
          ),
          const ActionField(key: 'originTitle', label: 'Origin title (optional)', optional: true),
          _tencentKeyField,
        ],
        validate: _validateOrigin,
        runner: AppActionRunner(
          (v) => TencentMaps.directionsWithCoords(
            destination: v.coordinate('lat', 'lng'),
            origin: v.optionalCoordinate('originLat', 'originLng'),
            destinationTitle: v.optionalValue('destinationTitle'),
            originTitle: v.optionalValue('originTitle'),
            referer: v.value('referer'),
          ),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'air_navigation_pro',
    name: 'Air Navigation Pro',
    assetName: 'assets/air_navigation_pro.png',
    category: CatalogCategory.maps,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'AirNavigationPro.open()',
        buttonLabel: 'Open Air Navigation Pro',
        runner: OpenAppRunner(
          AirNavigationPro.open,
        ),
      ),
      ActionSpec(
        icon: Icons.map_rounded,
        title: 'View map',
        apiLabel: 'AirNavigationPro.view(coordinate)',
        buttonLabel: 'View location',
        fields: [
          _latField(value: '46.2044'),
          _lngField(value: '6.1432'),
        ],
        runner: AppActionRunner((v) => AirNavigationPro.view(coordinate: v.coordinate('lat', 'lng'))),
      ),
      ActionSpec(
        icon: Icons.near_me_rounded,
        title: 'Direct to',
        apiLabel: 'AirNavigationPro.directTo(destination)',
        buttonLabel: 'Direct to',
        fields: [
          _latField(value: '46.2381'),
          _lngField(value: '6.1090'),
        ],
        runner: AppActionRunner((v) => AirNavigationPro.directTo(destination: v.coordinate('lat', 'lng'))),
      ),

      ActionSpec(
        icon: Icons.near_me_rounded,
        title: 'Directions with coordinates',
        apiLabel: 'AirNavigationPro.directionsWithCoords(destination)',
        buttonLabel: 'Direct to',
        fields: [
          _latField(value: '46.2381'),
          _lngField(value: '6.1090'),
        ],
        runner: AppActionRunner(
          (v) => AirNavigationPro.directionsWithCoords(
            destination: v.coordinate('lat', 'lng'),
          ),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'mappls',
    name: 'Mappls',
    assetName: 'assets/mappls.png',
    category: CatalogCategory.maps,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Mappls.open()',
        buttonLabel: 'Open Mappls',
        runner: OpenAppRunner(Mappls.open),
      ),
      ActionSpec(
        icon: Icons.map_rounded,
        title: 'View map',
        apiLabel: 'Mappls.view(coordinate)',
        buttonLabel: 'View location',
        fields: [
          _latField(value: '28.6139'),
          _lngField(value: '77.2090'),
        ],
        runner: AppActionRunner(
          (v) => Mappls.view(coordinate: v.coordinate('lat', 'lng')),
        ),
      ),
      ActionSpec(
        icon: Icons.near_me_rounded,
        title: 'Directions with coordinates',
        apiLabel: 'Mappls.directionsWithCoords(destination, destinationTitle)',
        buttonLabel: 'Navigate',
        fields: [
          _latField(value: '28.6129'),
          _lngField(value: '77.2295'),
          const ActionField(
            key: 'destinationTitle',
            label: 'Destination title (optional)',
            optional: true,
            defaultValue: 'India Gate',
          ),
        ],
        runner: AppActionRunner(
          (v) => Mappls.directionsWithCoords(
            destination: v.coordinate('lat', 'lng'),
            destinationTitle: v.optionalValue('destinationTitle'),
          ),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'mapy_cz',
    name: 'Mapy.com',
    assetName: 'assets/mapy_cz.png',
    category: CatalogCategory.maps,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'MapyCz.open()',
        buttonLabel: 'Open Mapy.com',
        runner: OpenAppRunner(MapyCz.open),
      ),
      ActionSpec(
        icon: Icons.map_rounded,
        title: 'View map',
        apiLabel: 'MapyCz.view(coordinate, zoom)',
        buttonLabel: 'View location',
        fields: [
          _latField(value: '50.0755'),
          _lngField(value: '14.4378'),
          const ActionField(key: 'zoom', label: 'Zoom', defaultValue: '15'),
        ],
        runner: AppActionRunner(
          (v) => MapyCz.view(
            coordinate: v.coordinate('lat', 'lng'),
            zoom: int.tryParse(v.value('zoom')) ?? 16,
            mapSet: MapyCzMapSet.outdoor,
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.search_rounded,
        title: 'Search',
        apiLabel: 'MapyCz.search(query)',
        buttonLabel: 'Search Mapy.com',
        fields: const [ActionField(key: 'query', label: 'Query', defaultValue: 'coffee shop')],
        runner: AppActionRunner(
          (v) => MapyCz.search(query: v.value('query')),
        ),
      ),
      ActionSpec(
        icon: Icons.near_me_rounded,
        title: 'Directions with coordinates',
        apiLabel: 'MapyCz.directionsWithCoords(destination, routeType, navigate)',
        buttonLabel: 'Navigate',
        fields: [
          _latField(value: '50.0292'),
          _lngField(value: '14.3681'),
        ],
        runner: AppActionRunner(
          (v) => MapyCz.directionsWithCoords(
            destination: v.coordinate('lat', 'lng'),
            routeType: MapyCzRouteType.carFastTraffic,
            mapSet: MapyCzMapSet.traffic,
            navigate: true,
          ),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'tmap',
    name: 'TMAP',
    assetName: 'assets/tmap.png',
    category: CatalogCategory.maps,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'TMap.open()',
        buttonLabel: 'Open TMAP',
        runner: OpenAppRunner(TMap.open),
      ),
      ActionSpec(
        icon: Icons.map_rounded,
        title: 'View map',
        apiLabel: 'TMap.view(coordinate, title)',
        buttonLabel: 'View location',
        fields: [
          _latField(value: '37.5665'),
          _lngField(value: '126.9780'),
          const ActionField(key: 'title', label: 'Title (optional)', optional: true, defaultValue: 'Seoul City Hall'),
        ],
        runner: AppActionRunner(
          (v) => TMap.view(
            coordinate: v.coordinate('lat', 'lng'),
            title: v.optionalValue('title'),
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.near_me_rounded,
        title: 'Directions with coordinates',
        apiLabel: 'TMap.directionsWithCoords(destination, origin)',
        buttonLabel: 'Navigate',
        fields: [
          _latField(value: '37.5547'),
          _lngField(value: '126.9706'),
          const ActionField(
            key: 'destinationTitle',
            label: 'Destination title (optional)',
            optional: true,
            defaultValue: 'Seoul Station',
          ),
          ..._originFields,
          const ActionField(
            key: 'originTitle',
            label: 'Origin title (optional)',
            optional: true,
            defaultValue: 'City Hall',
          ),
        ],
        validate: _validateOrigin,
        runner: AppActionRunner(
          (v) => TMap.directionsWithCoords(
            destination: v.coordinate('lat', 'lng'),
            origin: v.optionalCoordinate('originLat', 'originLng'),
            destinationTitle: v.optionalValue('destinationTitle'),
            originTitle: v.optionalValue('originTitle'),
          ),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'kakao_map',
    name: 'KakaoMap',
    assetName: 'assets/kakao_map.png',
    category: CatalogCategory.maps,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'KakaoMap.open()',
        buttonLabel: 'Open KakaoMap',
        runner: OpenAppRunner(KakaoMap.open),
      ),
      ActionSpec(
        icon: Icons.map_rounded,
        title: 'View map',
        apiLabel: 'KakaoMap.view(coordinate)',
        buttonLabel: 'View location',
        fields: [
          _latField(value: '37.5665'),
          _lngField(value: '126.9780'),
        ],
        runner: AppActionRunner(
          (v) => KakaoMap.view(coordinate: v.coordinate('lat', 'lng')),
        ),
      ),
      ActionSpec(
        icon: Icons.near_me_rounded,
        title: 'Directions with coordinates',
        apiLabel: 'KakaoMap.directionsWithCoords(destination, origin)',
        buttonLabel: 'Navigate',
        fields: [
          _latField(value: '37.5547'),
          _lngField(value: '126.9706'),
          ..._originFields,
        ],
        validate: _validateOrigin,
        runner: AppActionRunner(
          (v) => KakaoMap.directionsWithCoords(
            destination: v.coordinate('lat', 'lng'),
            origin: v.optionalCoordinate('originLat', 'originLng'),
          ),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'here_wego',
    name: 'HERE WeGo',
    assetName: 'assets/here_wego.png',
    category: CatalogCategory.maps,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'HereWeGo.open()',
        buttonLabel: 'Open HERE WeGo',
        runner: OpenAppRunner(HereWeGo.open),
      ),
      ActionSpec(
        icon: Icons.map_rounded,
        title: 'View map',
        apiLabel: 'HereWeGo.view(coordinate, title, zoom)',
        buttonLabel: 'View location',
        fields: [
          _latField(value: '52.5163'),
          _lngField(value: '13.3777'),
          const ActionField(key: 'title', label: 'Title (optional)', optional: true, defaultValue: 'Brandenburg Gate'),
          const ActionField(key: 'zoom', label: 'Web zoom (0–20; ignored on mobile)', defaultValue: '15'),
        ],
        runner: AppActionRunner(
          (v) => HereWeGo.view(
            coordinate: v.coordinate('lat', 'lng'),
            title: v.optionalValue('title'),
            zoom: int.tryParse(v.value('zoom')) ?? 16,
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.near_me_rounded,
        title: 'Directions with coordinates',
        apiLabel: 'HereWeGo.directionsWithCoords(destination, origin)',
        buttonLabel: 'Plan route',
        fields: [
          _latField(value: '52.5163'),
          _lngField(value: '13.3777'),
          const ActionField(
            key: 'destinationTitle',
            label: 'Destination title (optional)',
            optional: true,
            defaultValue: 'Brandenburg Gate',
          ),
          ..._originFields,
          const ActionField(
            key: 'originTitle',
            label: 'Origin title (optional)',
            optional: true,
            defaultValue: 'Berlin Central Station',
          ),
        ],
        validate: _validateOrigin,
        runner: AppActionRunner(
          (v) => HereWeGo.directionsWithCoords(
            destination: v.coordinate('lat', 'lng'),
            origin: v.optionalCoordinate('originLat', 'originLng'),
            destinationTitle: v.optionalValue('destinationTitle'),
            originTitle: v.optionalValue('originTitle'),
          ),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'citymapper',
    name: 'Citymapper',
    assetName: 'assets/citymapper.png',
    category: CatalogCategory.maps,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Citymapper.open()',
        buttonLabel: 'Open Citymapper',
        runner: OpenAppRunner(Citymapper.open),
      ),
      ActionSpec(
        icon: Icons.map_rounded,
        title: 'View map',
        apiLabel: 'Citymapper.view(coordinate, title)',
        buttonLabel: 'Get directions to point',
        fields: [
          _latField(value: '51.503399'),
          _lngField(value: '-0.119519'),
          const ActionField(key: 'title', label: 'Title (optional)', optional: true, defaultValue: 'London Eye'),
        ],
        runner: AppActionRunner(
          (v) => Citymapper.view(
            coordinate: v.coordinate('lat', 'lng'),
            title: v.optionalValue('title'),
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.near_me_rounded,
        title: 'Directions with coordinates',
        apiLabel: 'Citymapper.directionsWithCoords(destination, origin)',
        buttonLabel: 'Navigate',
        fields: [
          _latField(value: '51.503399'),
          _lngField(value: '-0.119519'),
          const ActionField(
            key: 'destinationTitle',
            label: 'Destination title (optional)',
            optional: true,
            defaultValue: 'London Eye',
          ),
          ..._originFields,
          const ActionField(
            key: 'originTitle',
            label: 'Origin title (optional)',
            optional: true,
            defaultValue: 'Westminster',
          ),
        ],
        validate: _validateOrigin,
        runner: AppActionRunner(
          (v) => Citymapper.directionsWithCoords(
            destination: v.coordinate('lat', 'lng'),
            origin: v.optionalCoordinate('originLat', 'originLng'),
            destinationTitle: v.optionalValue('destinationTitle'),
            originTitle: v.optionalValue('originTitle'),
          ),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'osmand',
    name: 'OsmAnd',
    assetName: 'assets/osmand.png',
    category: CatalogCategory.maps,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'OsmAnd.open()',
        buttonLabel: 'Open OsmAnd',
        runner: OpenAppRunner(OsmAnd.open),
      ),
      ActionSpec(
        icon: Icons.map_rounded,
        title: 'View map',
        apiLabel: 'OsmAnd.view(coordinate, zoom)',
        buttonLabel: 'View location',
        fields: [
          _latField(value: '52.516275'),
          _lngField(value: '13.377704'),
          const ActionField(key: 'zoom', label: 'Zoom', defaultValue: '12'),
        ],
        runner: AppActionRunner(
          (v) => OsmAnd.view(
            coordinate: v.coordinate('lat', 'lng'),
            zoom: int.tryParse(v.value('zoom')) ?? 15,
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.near_me_rounded,
        title: 'Directions with coordinates',
        apiLabel: 'OsmAnd.directionsWithCoords(destination)',
        buttonLabel: 'Navigate',
        fields: [
          _latField(value: '52.516275'),
          _lngField(value: '13.377704'),
        ],
        runner: AppActionRunner(
          (v) => OsmAnd.directionsWithCoords(destination: v.coordinate('lat', 'lng')),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'google_maps_go',
    name: 'Google Maps Go (experimental)',
    assetName: 'assets/google_maps_go.png',
    category: CatalogCategory.maps,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'GoogleMapsGo.open()',
        buttonLabel: 'Open GoogleMapsGo',
        runner: OpenAppRunner(GoogleMapsGo.open),
      ),
      ActionSpec(
        icon: Icons.map_rounded,
        title: 'View map',
        apiLabel: 'GoogleMapsGo.view(coordinate)',
        buttonLabel: 'View location',
        fields: [
          _latField(value: '52.516275'),
          _lngField(value: '13.377704'),
        ],
        runner: AppActionRunner(
          (v) => GoogleMapsGo.view(
            coordinate: v.coordinate('lat', 'lng'),
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.search,
        title: 'Search',
        apiLabel: 'GoogleMapsGo.search(query)',
        buttonLabel: 'Search',
        fields: const [ActionField(key: 'query', label: 'Query', defaultValue: 'Cafe')],
        runner: AppActionRunner((v) => GoogleMapsGo.search(query: v.value('query'))),
      ),
      ActionSpec(
        icon: Icons.near_me_rounded,
        title: 'Directions with coordinates',
        apiLabel: 'GoogleMapsGo.directionsWithCoords(destination)',
        buttonLabel: 'Navigate',
        fields: [
          _latField(value: '52.516275'),
          _lngField(value: '13.377704'),
        ],
        runner: AppActionRunner(
          (v) => GoogleMapsGo.directionsWithCoords(destination: v.coordinate('lat', 'lng')),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'osm_and_plus',
    name: 'OsmAnd+ (experimental)',
    assetName: 'assets/osm_and_plus.png',
    category: CatalogCategory.maps,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'OsmAndPlus.open()',
        buttonLabel: 'Open OsmAndPlus',
        runner: OpenAppRunner(OsmAndPlus.open),
      ),
      ActionSpec(
        icon: Icons.map_rounded,
        title: 'View map',
        apiLabel: 'OsmAndPlus.view(coordinate)',
        buttonLabel: 'View location',
        fields: [
          _latField(value: '52.516275'),
          _lngField(value: '13.377704'),
        ],
        runner: AppActionRunner(
          (v) => OsmAndPlus.view(
            coordinate: v.coordinate('lat', 'lng'),
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.near_me_rounded,
        title: 'Directions with coordinates',
        apiLabel: 'OsmAndPlus.directionsWithCoords(destination)',
        buttonLabel: 'Navigate',
        fields: [
          _latField(value: '52.516275'),
          _lngField(value: '13.377704'),
        ],
        runner: AppActionRunner(
          (v) => OsmAndPlus.directionsWithCoords(destination: v.coordinate('lat', 'lng')),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'petal_maps',
    name: 'Petal Maps (experimental)',
    assetName: 'assets/petal_maps.png',
    category: CatalogCategory.maps,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'PetalMaps.open()',
        buttonLabel: 'Open PetalMaps',
        runner: OpenAppRunner(PetalMaps.open),
      ),
      ActionSpec(
        icon: Icons.map_rounded,
        title: 'View map',
        apiLabel: 'PetalMaps.view(coordinate)',
        buttonLabel: 'View location',
        fields: [
          _latField(value: '52.516275'),
          _lngField(value: '13.377704'),
        ],
        runner: AppActionRunner(
          (v) => PetalMaps.view(
            coordinate: v.coordinate('lat', 'lng'),
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.search,
        title: 'Search',
        apiLabel: 'PetalMaps.search(query)',
        buttonLabel: 'Search',
        fields: const [ActionField(key: 'query', label: 'Query', defaultValue: 'Cafe')],
        runner: AppActionRunner((v) => PetalMaps.search(query: v.value('query'))),
      ),
      ActionSpec(
        icon: Icons.near_me_rounded,
        title: 'Directions with coordinates',
        apiLabel: 'PetalMaps.directionsWithCoords(destination, origin)',
        buttonLabel: 'Navigate',
        fields: [
          _latField(value: '52.50', key: 'fromLat', label: 'Origin latitude'),
          _lngField(value: '13.39', key: 'fromLng', label: 'Origin longitude'),
          _latField(value: '52.516275'),
          _lngField(value: '13.377704'),
        ],
        runner: AppActionRunner(
          (v) => PetalMaps.directionsWithCoords(
            destination: v.coordinate('lat', 'lng'),
            origin: v.coordinate('fromLat', 'fromLng'),
          ),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'maps_me',
    name: 'MAPS.ME (experimental)',
    assetName: 'assets/maps_me.png',
    category: CatalogCategory.maps,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'MapsMe.open()',
        buttonLabel: 'Open MapsMe',
        runner: OpenAppRunner(MapsMe.open),
      ),
      ActionSpec(
        icon: Icons.map_rounded,
        title: 'View map',
        apiLabel: 'MapsMe.view(coordinate, label)',
        buttonLabel: 'View location',
        fields: [
          _latField(value: '52.516275'),
          _lngField(value: '13.377704'),
          const ActionField(key: 'label', label: 'Label', defaultValue: 'Berlin'),
        ],
        runner: AppActionRunner(
          (v) => MapsMe.view(
            coordinate: v.coordinate('lat', 'lng'),
            label: v.value('label'),
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.near_me_rounded,
        title: 'Directions with coordinates',
        apiLabel: 'MapsMe.directionsWithCoords(destination, origin)',
        buttonLabel: 'Navigate',
        fields: [
          _latField(value: '52.50', key: 'fromLat', label: 'Origin latitude'),
          _lngField(value: '13.39', key: 'fromLng', label: 'Origin longitude'),
          _latField(value: '52.516275'),
          _lngField(value: '13.377704'),
        ],
        runner: AppActionRunner(
          (v) => MapsMe.directionsWithCoords(
            destination: v.coordinate('lat', 'lng'),
            origin: v.coordinate('fromLat', 'fromLng'),
          ),
        ),
      ),
    ],
  ),
];
