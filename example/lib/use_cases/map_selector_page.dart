import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/theme/app_theme.dart';
import 'package:deeplink_x_example/use_cases/use_case_support.dart';
import 'package:deeplink_x_example/widgets/blocks.dart';
import 'package:deeplink_x_example/widgets/buttons.dart';
import 'package:deeplink_x_example/widgets/inputs.dart';
import 'package:deeplink_x_example/widgets/screen_header.dart';
import 'package:material_ui/material_ui.dart';

const _tencentMapsExampleKey = 'YOUR_TENCENT_MAPS_KEY';
const _naverMapLaunchParams = NaverMapLaunchParams(
  androidAppName: 'io.github.deeplinkx.demo',
  iosAppName: 'com.example.deeplinkXExample',
);

/// Demonstrates automatic and manual navigation-app selection.
class MapSelectorPage extends StatefulWidget {
  /// Creates the map-selector use case.
  const MapSelectorPage({this.deeplinkX, super.key});

  /// Optional launcher override used by widget tests.
  final DeeplinkX? deeplinkX;

  @override
  State<MapSelectorPage> createState() => _MapSelectorPageState();
}

class _MapSelectorPageState extends State<MapSelectorPage> {
  late final DeeplinkX _deeplinkX = widget.deeplinkX ?? DeeplinkX();
  final _latitudeController = TextEditingController(text: '37.5665');
  final _longitudeController = TextEditingController(text: '126.9780');

  final _originLat = TextEditingController();
  final _originLng = TextEditingController();

  @override
  void dispose() {
    _originLat.dispose();
    _originLng.dispose();
    _latitudeController.dispose();
    _longitudeController.dispose();
    super.dispose();
  }

  Coordinate? _coordinate() {
    final latitude = double.tryParse(_latitudeController.text.trim());
    final longitude = double.tryParse(_longitudeController.text.trim());
    if (latitude == null || longitude == null || !latitude.isFinite || !longitude.isFinite) {
      showInputError(context, 'Enter valid latitude and longitude values.');
      return null;
    }
    if (latitude < -90 || latitude > 90 || longitude < -180 || longitude > 180) {
      showInputError(context, 'Latitude must be −90…90 and longitude must be −180…180.');
      return null;
    }
    return Coordinate(latitude: latitude, longitude: longitude);
  }

  bool _isNaverCoordinate(Coordinate coordinate) =>
      coordinate.latitude >= 31.43 &&
      coordinate.latitude <= 44.35 &&
      coordinate.longitude >= 122.37 &&
      coordinate.longitude <= 132.00;

  List<LaunchOption<MapDirectionsWithCoordsAction>> _options(Coordinate destination, Coordinate? origin) => [
    LaunchOption(
      id: 'google-maps',
      title: 'Google Maps',
      app: GoogleMaps.directionsWithCoords(destination: destination),
      fallbackLabel: 'Google Maps web',
      assetName: 'assets/google_maps.png',
    ),
    LaunchOption(
      id: 'amap',
      title: 'Amap',
      app: Amap.directionsWithCoords(destination: destination),
      fallbackLabel: 'Amap web',
      assetName: 'assets/amap.png',
    ),
    LaunchOption(
      id: 'baidu-maps',
      title: 'Baidu Maps',
      app: BaiduMaps.directionsWithCoords(destination: destination),
      fallbackLabel: 'Baidu Maps web',
      assetName: 'assets/baidu_maps.png',
    ),
    if (_isNaverCoordinate(destination))
      LaunchOption(
        id: 'naver-map',
        title: 'NAVER Map',
        app: NaverMap.directionsWithCoords(destination: destination, launchParams: _naverMapLaunchParams),
        fallbackLabel: 'NAVER Map web',
        assetName: 'assets/naver_map.png',
      ),
    LaunchOption(
      id: 'apple-maps',
      title: 'Apple Maps',
      app: AppleMaps.directionsWithCoords(destination: destination),
      fallbackLabel: 'Apple Maps web',
      assetName: 'assets/apple_maps.png',
    ),
    LaunchOption(
      id: '2gis',
      title: '2GIS',
      app: TwoGis.directionsWithCoords(destination: destination),
      fallbackLabel: '2GIS web',
      assetName: 'assets/2gis.png',
    ),
    LaunchOption(
      id: 'waze',
      title: 'Waze',
      app: Waze.directionsWithCoords(destination: destination),
      fallbackLabel: 'Waze web',
      assetName: 'assets/waze.png',
    ),
    LaunchOption(
      id: 'sygic',
      title: 'Sygic',
      app: Sygic.directionsWithCoords(destination: destination),
      fallbackLabel: 'Sygic website',
      assetName: 'assets/sygic.png',
    ),
    LaunchOption(
      id: 'sygic-truck',
      title: 'Sygic Truck',
      app: SygicTruck.directionsWithCoords(destination: destination),
      fallbackLabel: 'Sygic Truck website',
      assetName: 'assets/sygic_truck.png',
    ),
    LaunchOption(
      id: 'copilot',
      title: 'CoPilot',
      app: Copilot.directionsWithCoords(destination: destination),
      fallbackLabel: 'CoPilot website',
      assetName: 'assets/copilot.png',
    ),
    LaunchOption(
      id: 'tomtom-go-fleet',
      title: 'TomTom GO Fleet',
      app: TomTomGoFleet.directionsWithCoords(destination: destination),
      fallbackLabel: 'TomTom Fleet website',
      assetName: 'assets/tomtom_go_fleet.png',
    ),
    LaunchOption(
      id: 'tomtom-go-expert',
      title: 'TomTom GO Expert',
      app: TomTomGoExpert.directionsWithCoords(destination: destination),
      fallbackLabel: 'TomTom GO Expert website',
      assetName: 'assets/tomtom_go_expert.png',
    ),
    LaunchOption(
      id: 'moovit',
      title: 'Moovit',
      app: Moovit.directionsWithCoords(destination: destination),
      fallbackLabel: 'Moovit web',
      assetName: 'assets/moovit.png',
    ),
    LaunchOption(
      id: 'air-navigation-pro',
      title: 'Air Navigation Pro',
      app: AirNavigationPro.directionsWithCoords(destination: destination),
      fallbackLabel: 'Air Navigation Pro web',
      assetName: 'assets/air_navigation_pro.png',
    ),
    LaunchOption(
      id: 'mappls',
      title: 'Mappls',
      app: Mappls.directionsWithCoords(destination: destination),
      fallbackLabel: 'Mappls web',
      assetName: 'assets/mappls.png',
    ),
    LaunchOption(
      id: 'mapy-cz',
      title: 'Mapy.com',
      app: MapyCz.directionsWithCoords(destination: destination),
      fallbackLabel: 'Mapy.com web',
      assetName: 'assets/mapy_cz.png',
    ),
    LaunchOption(
      id: 'tmap',
      title: 'TMAP',
      app: TMap.directionsWithCoords(destination: destination),
      fallbackLabel: 'TMAP website',
      assetName: 'assets/tmap.png',
    ),
    LaunchOption(
      id: 'kakao-map',
      title: 'KakaoMap',
      app: KakaoMap.directionsWithCoords(destination: destination),
      fallbackLabel: 'KakaoMap website',
      assetName: 'assets/kakao_map.png',
    ),
    LaunchOption(
      id: 'here-wego',
      title: 'HERE WeGo',
      app: HereWeGo.directionsWithCoords(destination: destination),
      fallbackLabel: 'HERE WeGo web',
      assetName: 'assets/here_wego.png',
    ),
    LaunchOption(
      id: 'citymapper',
      title: 'Citymapper',
      app: Citymapper.directionsWithCoords(destination: destination),
      fallbackLabel: 'Citymapper web',
      assetName: 'assets/citymapper.png',
    ),
    LaunchOption(
      id: 'osmand',
      title: 'OsmAnd',
      app: OsmAnd.directionsWithCoords(destination: destination),
      fallbackLabel: 'OsmAnd web',
      assetName: 'assets/osmand.png',
    ),
    LaunchOption(
      id: 'neshan',
      title: 'Neshan',
      app: Neshan.directionsWithCoords(destination: destination),
      fallbackLabel: 'Neshan web',
      assetName: 'assets/neshan.png',
    ),
    LaunchOption(
      id: 'yandex-maps',
      title: 'Yandex Maps',
      app: YandexMaps.directionsWithCoords(destination: destination),
      fallbackLabel: 'Yandex Maps web',
      assetName: 'assets/yandex_maps.png',
    ),
    LaunchOption(
      id: 'yandex-navigator',
      title: 'Yandex Navigator',
      app: YandexNavigator.directionsWithCoords(destination: destination),
      fallbackLabel: 'Yandex Maps web',
      assetName: 'assets/yandex_navigator.png',
    ),
    LaunchOption(
      id: 'tencent-maps',
      title: 'Tencent Maps',
      app: TencentMaps.directionsWithCoords(destination: destination, referer: _tencentMapsExampleKey),
      fallbackLabel: 'Tencent Maps web',
      assetName: 'assets/tencent_maps.png',
    ),
    LaunchOption(
      id: 'google-maps-go',
      title: 'Google Maps Go',
      app: GoogleMapsGo.directionsWithCoords(destination: destination),
      fallbackLabel: 'Check available routes',
      assetName: 'assets/google_maps_go.png',
    ),
    LaunchOption(
      id: 'osm-and-plus',
      title: 'OsmAnd+',
      app: OsmAndPlus.directionsWithCoords(destination: destination),
      fallbackLabel: 'Check available routes',
      assetName: 'assets/osm_and_plus.png',
    ),
    if (origin != null)
      LaunchOption(
        id: 'maps-me',
        title: 'MAPS.ME',
        app: MapsMe.directionsWithCoords(destination: destination, origin: origin),
        fallbackLabel: 'Check available routes',
        assetName: 'assets/maps_me.png',
      ),
    if (origin != null)
      LaunchOption(
        id: 'petal-maps',
        title: 'Petal Maps',
        app: PetalMaps.directionsWithCoords(destination: destination, origin: origin),
        fallbackLabel: 'Check available routes',
        assetName: 'assets/petal_maps.png',
      ),
  ];

  Future<void> _showMaps() async {
    final destination = _coordinate();
    if (destination == null) {
      return;
    }
    Coordinate? origin;
    if (_originLat.text.trim().isNotEmpty || _originLng.text.trim().isNotEmpty) {
      final lat = double.tryParse(_originLat.text.trim());
      final lng = double.tryParse(_originLng.text.trim());
      if (lat == null || lng == null || !lat.isFinite || !lng.isFinite || lat.abs() > 90 || lng.abs() > 180) {
        showInputError(context, 'Enter both origin coordinates within range or leave both empty.');
        return;
      }
      origin = Coordinate(latitude: lat, longitude: lng);
    }
    final options = _options(destination, origin);
    await showLaunchSelector<MapDirectionsWithCoordsAction>(
      context: context,
      title: 'Choose a navigation app',
      automaticSubtitle: 'Try installed providers in order, then try their available web links in order.',
      deeplinkX: _deeplinkX,
      options: options,
      onAutomatic: () => _deeplinkX.launchMapDirectionsWithCoordsAction(
        actions: options.map((option) => option.app).toList(),
      ),
      onSelected: _deeplinkX.launchAction,
      pickLabel: 'Or pick a provider',
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const ScreenHeader(title: 'Map Selector'),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
                children: [
                  const TitleBlock(
                    title: 'Navigate to coordinates',
                    description:
                        'Enter a destination, then choose a map provider or let DeeplinkX select automatically.',
                  ),
                  const SizedBox(height: 12),
                  InputsRow(
                    children: [
                      LabeledField(
                        key: const ValueKey('map-latitude'),
                        label: 'Latitude',
                        controller: _latitudeController,
                        fillColor: palette.card,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
                      ),
                      LabeledField(
                        key: const ValueKey('map-longitude'),
                        label: 'Longitude',
                        controller: _longitudeController,
                        fillColor: palette.card,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const NoteText(
                    'Optional origin for providers that require a starting point. Leave both fields empty to skip them.',
                  ),
                  InputsRow(
                    children: [
                      LabeledField(
                        key: const ValueKey('origin-lat'),
                        label: 'Origin latitude',
                        controller: _originLat,
                        fillColor: palette.card,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
                      ),
                      LabeledField(
                        key: const ValueKey('origin-lng'),
                        label: 'Origin longitude',
                        controller: _originLng,
                        fillColor: palette.card,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  AccentButton(
                    key: const ValueKey('open-map-selector'),
                    label: 'Choose navigation app',
                    icon: Icons.directions_rounded,
                    onPressed: _showMaps,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
