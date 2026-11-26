import 'package:deeplink_x/src/src.dart';

/// OsmAnd app for iOS and Android.
///
/// iOS query scheme in `LSApplicationQueriesSchemes`: `osmandmaps`.
/// Android visibility query: `<package android:name="net.osmand" />`.
///
/// ```dart
/// await DeeplinkX().launchApp(OsmAnd.open());
/// ```
///
/// [Provider guide](https://p-hatan.com/deeplink-x/apps/osmand/).
class OsmAnd extends App implements DownloadableApp, CatalogProvider {
  /// Creates a new [OsmAnd.new] instance.
  OsmAnd();

  /// Creates an action to open the OsmAnd app.
  factory OsmAnd.open() => OsmAnd();

  /// Creates an action to show [coordinate] on the map.
  static OsmAndViewAction view({
    required Coordinate coordinate,
    int zoom = 15,
  }) => OsmAndViewAction(
    coordinate: coordinate,
    zoom: zoom,
  );

  /// Creates a coordinate-based directions action.
  ///
  /// Requests native directions from the current location. The web fallback
  /// preselects the destination; the user may need to choose a starting point.
  static OsmAndDirectionsWithCoordsAction directionsWithCoords({
    required Coordinate destination,
  }) => OsmAndDirectionsWithCoordsAction(
    destination: destination,
  );

  @override
  String get providerId => 'osmand';

  /// Store actions for OsmAnd.
  @override
  List<StoreOpenAppPageAction> get storeActions => [
    PlayStore.openAppPage(packageName: 'net.osmand'),
    IOSAppStore.openAppPage(
      appId: '934850257',
      appName: 'osmand-maps-travel-navigate',
    ),
  ];

  /// Android package name.
  @override
  String get androidPackageName => 'net.osmand';

  /// The legacy scheme used for iOS installation checks and whole-app opening.
  ///
  /// Navigation actions use HTTPS links instead. Current source registers a
  /// configurable scheme; this legacy value still needs device validation.
  @override
  String get customScheme => 'osmandmaps';

  /// macOS is not supported.
  @override
  String? get macosBundleIdentifier => null;

  /// Supported mobile platforms.
  @override
  List<PlatformType> get supportedPlatforms => [PlatformType.ios, PlatformType.android];

  /// OsmAnd website used as the app fallback.
  @override
  Uri get website => Uri.parse('https://osmand.net');
}

/// Shows a coordinate in OsmAnd.
class OsmAndViewAction extends OsmAnd implements IntentAppLinkAction, Fallbackable, MapViewAction {
  /// Creates an OsmAnd view action.
  OsmAndViewAction({
    required this.coordinate,
    required this.zoom,
  });

  /// Coordinate to display.
  @override
  final Coordinate coordinate;

  /// Map zoom.
  final int zoom;

  Map<String, String> get _queryParameters => {
    'lat': coordinate.latitude.toString(),
    'lon': coordinate.longitude.toString(),
    'z': zoom.toString(),
  };

  @override
  Uri get appLink => fallbackLink;

  @override
  AndroidIntentOption get androidIntentOptions => AndroidIntentOption(
    action: 'action_view',
    data: Uri(
      scheme: 'https',
      host: 'osmand.net',
      path: 'go',
      queryParameters: _queryParameters,
    ).toString(),
    package: androidPackageName,
    flags: const [0x10000000],
  );

  @override
  Uri get fallbackLink => Uri(
    scheme: 'https',
    host: 'osmand.net',
    path: 'map/',
    queryParameters: {'pin': coordinate.toString()},
    fragment: '$zoom/${coordinate.latitude}/${coordinate.longitude}',
  );
}

/// Builds a coordinate route in OsmAnd.
class OsmAndDirectionsWithCoordsAction extends OsmAnd
    implements IntentAppLinkAction, Fallbackable, MapDirectionsWithCoordsAction {
  /// Creates an OsmAnd coordinate directions action.
  OsmAndDirectionsWithCoordsAction({
    required this.destination,
  });

  /// Destination coordinate.
  @override
  final Coordinate destination;

  @override
  Uri get appLink => Uri(
    scheme: 'https',
    host: 'osmand.net',
    path: 'map/',
    queryParameters: {
      'end': destination.toString(),
      'finish': destination.toString(),
    },
    fragment: '15/${destination.latitude}/${destination.longitude}',
  );

  @override
  AndroidIntentOption get androidIntentOptions => AndroidIntentOption(
    action: 'action_view',
    data: 'osmand.navigation:q=${destination.toString()}',
    package: androidPackageName,
    flags: const [0x10000000],
  );

  @override
  Uri get fallbackLink => Uri(
    scheme: 'https',
    host: 'osmand.net',
    path: 'map/',
    queryParameters: {'finish': destination.toString()},
    fragment: '15/${destination.latitude}/${destination.longitude}',
  );
}
