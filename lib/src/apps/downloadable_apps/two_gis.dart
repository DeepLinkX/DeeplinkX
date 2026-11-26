import 'package:deeplink_x/src/src.dart';

/// 2GIS app for iOS and Android.
///
/// iOS query scheme in `LSApplicationQueriesSchemes`: `dgis`.
/// Android visibility query: `<package android:name="ru.dublgis.dgismobile" />`.
/// Include Android VIEW queries for `dgis`.
///
/// ```dart
/// await DeeplinkX().launchApp(TwoGis.open());
/// ```
///
/// [Provider guide](https://p-hatan.com/deeplink-x/apps/2gis/).
class TwoGis extends App implements DownloadableApp, CatalogProvider {
  /// Creates a new [TwoGis] instance.
  TwoGis();

  /// Creates an action to open the 2GIS app.
  factory TwoGis.open() => TwoGis();

  /// Creates an action to show [coordinate] on the map.
  ///
  /// Android 2GIS does not support a marker-by-coordinate URI, so the Android
  /// intent opens the supported route flow to the coordinate.
  static TwoGisViewAction view({
    required Coordinate coordinate,
  }) => TwoGisViewAction(
    coordinate: coordinate,
  );

  /// Creates a coordinate-based directions action.
  static TwoGisDirectionsWithCoordsAction directionsWithCoords({
    required Coordinate destination,
    Coordinate? origin,
    TwoGisTravelMode mode = TwoGisTravelMode.driving,
  }) => TwoGisDirectionsWithCoordsAction(
    destination: destination,
    origin: origin,
    mode: mode,
  );

  @override
  String get providerId => '2gis';

  /// Store actions for 2GIS.
  @override
  List<StoreOpenAppPageAction> get storeActions => [
    PlayStore.openAppPage(packageName: 'ru.dublgis.dgismobile'),
    IOSAppStore.openAppPage(
      appId: '481627348',
      appName: '2gis-map-navigation-tracker',
    ),
  ];

  /// Android package name.
  @override
  String get androidPackageName => 'ru.dublgis.dgismobile';

  /// Custom scheme for 2GIS.
  @override
  String get customScheme => 'dgis';

  /// macOS is not supported.
  @override
  String? get macosBundleIdentifier => null;

  /// Supported mobile platforms.
  @override
  List<PlatformType> get supportedPlatforms => [PlatformType.ios, PlatformType.android];

  /// 2GIS website used as the app fallback.
  @override
  Uri get website => Uri.parse('https://2gis.ru');
}

/// 2GIS travel modes.
enum TwoGisTravelMode {
  /// Compatibility alias for car routing.
  @Deprecated('Use TwoGisTravelMode.driving instead.')
  auto('car', androidValue: 'car'),

  /// Car routing.
  driving('car', androidValue: 'car'),

  /// Public transit routing.
  transit('ctx', androidValue: 'bus'),

  /// Walking routing.
  walking('pedestrian', androidValue: 'pedestrian');

  const TwoGisTravelMode(this.value, {required this.androidValue});

  /// Provider-documented URI path value used by custom links and fallbacks.
  final String value;

  /// URI path value accepted by the current Android app.
  final String androidValue;
}

/// Shows a coordinate in 2GIS.
class TwoGisViewAction extends TwoGis implements IntentAppLinkAction, Fallbackable, MapViewAction {
  /// Creates a 2GIS view action.
  TwoGisViewAction({
    required this.coordinate,
  });

  /// Coordinate to display.
  @override
  final Coordinate coordinate;

  @override
  Uri get appLink => _twoGisUri('geo/${_lngLat(coordinate)}');

  @override
  AndroidIntentOption get androidIntentOptions => AndroidIntentOption(
    action: 'action_view',
    data: _twoGisUri('routeSearch/rsType/car/to/${_lngLat(coordinate)}').toString(),
    package: androidPackageName,
    flags: const [0x10000000],
  );

  @override
  Uri get fallbackLink => _twoGisWebUri('geo/${_lngLat(coordinate)}');
}

/// Builds a coordinate route in 2GIS.
class TwoGisDirectionsWithCoordsAction extends TwoGis
    implements IntentAppLinkAction, Fallbackable, MapDirectionsWithCoordsAction {
  /// Creates a 2GIS coordinate directions action.
  TwoGisDirectionsWithCoordsAction({
    required this.destination,
    this.origin,
    this.mode = TwoGisTravelMode.driving,
  });

  /// Destination coordinate.
  @override
  final Coordinate destination;

  /// Optional origin coordinate.
  final Coordinate? origin;

  /// Travel mode.
  final TwoGisTravelMode mode;

  String _routePath(String travelMode) => [
    'routeSearch',
    'rsType',
    travelMode,
    if (origin != null) ...['from', _lngLat(origin!)],
    'to',
    _lngLat(destination),
  ].join('/');

  @override
  Uri get appLink => _twoGisUri(_routePath(mode.value));

  @override
  AndroidIntentOption get androidIntentOptions => AndroidIntentOption(
    action: 'action_view',
    data: _twoGisUri(_routePath(mode.androidValue)).toString(),
    package: androidPackageName,
    flags: const [0x10000000],
  );

  @override
  Uri get fallbackLink => _twoGisWebUri(_routePath(mode.value));
}

String _lngLat(Coordinate coordinate) => '${coordinate.longitude},${coordinate.latitude}';

Uri _twoGisUri(String path) => Uri.parse('dgis://2gis.ru/$path');

Uri _twoGisWebUri(String path) => Uri.parse('https://2gis.ru/$path');
