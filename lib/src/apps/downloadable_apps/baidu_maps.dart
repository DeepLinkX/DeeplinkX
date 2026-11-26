import 'package:deeplink_x/src/src.dart';

const _defaultSourceApplication = 'deeplink_x';
const _currentLocation = '我的位置';
const _newTaskFlag = 0x10000000;

/// Baidu Maps application.
///
/// Implements Baidu Maps URI actions for Android and iOS.
///
/// iOS query scheme in `LSApplicationQueriesSchemes`: `baidumap`.
/// Android visibility query: `<package android:name="com.baidu.BaiduMap" />`.
/// Include Android VIEW queries for `baidumap`.
///
/// ```dart
/// await DeeplinkX().launchApp(BaiduMaps.open());
/// ```
///
/// [Provider guide](https://p-hatan.com/deeplink-x/apps/baidu-maps/).
class BaiduMaps extends App implements DownloadableApp, CatalogProvider {
  /// Creates a new [BaiduMaps] instance.
  BaiduMaps({
    String sourceApplication = _defaultSourceApplication,
  }) : sourceApplication = _validatedSourceApplication(sourceApplication);

  /// Creates an action to open the Baidu Maps app.
  factory BaiduMaps.open({
    String sourceApplication = _defaultSourceApplication,
  }) => BaiduMaps(
    sourceApplication: sourceApplication,
  );

  /// Identifier of the application launching Baidu Maps.
  final String sourceApplication;

  @override
  String get providerId => 'baidu_maps';

  /// Store actions for Baidu Maps.
  @override
  List<StoreOpenAppPageAction> get storeActions => [
    PlayStore.openAppPage(packageName: 'com.baidu.BaiduMap'),
    IOSAppStore.openAppPage(appId: '452186370', appName: 'baidu-maps'),
  ];

  /// Android package name for Baidu Maps.
  @override
  String get androidPackageName => 'com.baidu.BaiduMap';

  /// Baidu Maps custom URL scheme.
  @override
  String get customScheme => 'baidumap';

  /// macOS is not supported.
  @override
  String? get macosBundleIdentifier => null;

  /// Supported platforms.
  @override
  List<PlatformType> get supportedPlatforms => [PlatformType.ios, PlatformType.android];

  /// Baidu Maps website.
  @override
  Uri get website => Uri.parse('https://map.baidu.com');

  /// Creates an action that shows a coordinate marker.
  static BaiduMapsViewAction view({
    required Coordinate coordinate,
    String? title,
    String? content,
    int? zoom,
    BaiduMapsCoordType coordType = BaiduMapsCoordType.bd09ll,
    bool traffic = false,
    String sourceApplication = _defaultSourceApplication,
  }) => BaiduMapsViewAction(
    coordinate: coordinate,
    coordType: coordType,
    traffic: traffic,

    title: title,
    content: content,
    zoom: zoom,
    sourceApplication: sourceApplication,
  );

  /// Creates an action that searches for places.
  static BaiduMapsSearchAction search({
    required String query,
    String? region,
    Coordinate? center,
    BaiduMapsBounds? bounds,
    int? radius,
    int? zoom,
    BaiduMapsCoordType coordType = BaiduMapsCoordType.bd09ll,
    String sourceApplication = _defaultSourceApplication,
  }) => BaiduMapsSearchAction(
    query: query,
    coordType: coordType,

    region: region,
    center: center,
    bounds: bounds,
    radius: radius,
    zoom: zoom,
    sourceApplication: sourceApplication,
  );

  /// Creates an action that searches nearby places.
  static BaiduMapsNearbySearchAction nearbySearch({
    required String query,
    Coordinate? center,
    int? radius,
    BaiduMapsCoordType coordType = BaiduMapsCoordType.bd09ll,
    String sourceApplication = _defaultSourceApplication,
  }) => BaiduMapsNearbySearchAction(
    query: query,
    coordType: coordType,

    center: center,
    radius: radius,
    sourceApplication: sourceApplication,
  );

  /// Creates an action that searches a transit line.
  static BaiduMapsLineAction line({
    required String name,
    String? region,
    int? zoom,
    String sourceApplication = _defaultSourceApplication,
  }) => BaiduMapsLineAction(
    name: name,
    region: region,
    zoom: zoom,
    sourceApplication: sourceApplication,
  );

  /// Creates an action that plans a route to [destination].
  static BaiduMapsDirectionsAction directions({
    required String destination,
    String? origin,
    String? region,
    BaiduMapsTravelMode mode = BaiduMapsTravelMode.driving,
    BaiduMapsCoordType coordType = BaiduMapsCoordType.bd09ll,
    String sourceApplication = _defaultSourceApplication,
  }) => BaiduMapsDirectionsAction(
    destination: destination,
    mode: mode,
    coordType: coordType,

    origin: origin,
    region: region,
    sourceApplication: sourceApplication,
  );

  /// Creates an action that plans a route to [destination] coordinates.
  static BaiduMapsDirectionsWithCoordsAction directionsWithCoords({
    required Coordinate destination,
    Coordinate? origin,
    String? destinationTitle,
    String? originTitle,
    String? region,
    BaiduMapsTravelMode mode = BaiduMapsTravelMode.driving,
    BaiduMapsCoordType coordType = BaiduMapsCoordType.bd09ll,
    String sourceApplication = _defaultSourceApplication,
  }) => BaiduMapsDirectionsWithCoordsAction(
    destination: destination,
    mode: mode,
    coordType: coordType,

    origin: origin,
    destinationTitle: destinationTitle,
    originTitle: originTitle,
    region: region,
    sourceApplication: sourceApplication,
  );

  /// Creates an action that starts native turn-by-turn navigation.
  static BaiduMapsNavigateAction navigate({
    required Coordinate destination,
    String? destinationTitle,
    BaiduMapsNavigationMode mode = BaiduMapsNavigationMode.driving,
    BaiduMapsCoordType coordType = BaiduMapsCoordType.bd09ll,
    String sourceApplication = _defaultSourceApplication,
  }) => BaiduMapsNavigateAction(
    destination: destination,
    destinationTitle: destinationTitle,
    mode: mode,
    coordType: coordType,
    sourceApplication: sourceApplication,
  );
}

/// Coordinate system used by Baidu Maps URI actions.
enum BaiduMapsCoordType {
  /// Baidu latitude/longitude coordinates.
  bd09ll('bd09ll'),

  /// Baidu Mercator coordinates.
  bd09mc('bd09mc'),

  /// GCJ-02 coordinates.
  gcj02('gcj02'),

  /// WGS84 coordinates.
  wgs84('wgs84');

  /// Creates a new [BaiduMapsCoordType].
  const BaiduMapsCoordType(this.value);

  /// URI query value.
  final String value;
}

/// Route planning modes supported by Baidu Maps URI route planning.
enum BaiduMapsTravelMode {
  /// Driving route.
  driving('driving'),

  /// Public transit route.
  transit('transit'),

  /// Walking route.
  walking('walking'),

  /// Bicycling route.
  riding('riding');

  /// Creates a new [BaiduMapsTravelMode].
  const BaiduMapsTravelMode(this.value);

  /// URI query value.
  final String value;
}

/// Native navigation modes supported by Baidu Maps.
enum BaiduMapsNavigationMode {
  /// Driving navigation.
  driving(androidPath: 'navi', iosPath: 'navi'),

  /// Walking navigation.
  walking(androidPath: 'walknavi', iosPath: 'walknavi'),

  /// Bicycling navigation.
  riding(androidPath: 'bikenavi', iosPath: 'ridenavi');

  /// Creates a new [BaiduMapsNavigationMode].
  const BaiduMapsNavigationMode({
    required this.androidPath,
    required this.iosPath,
  });

  /// Android URI path segment.
  final String androidPath;

  /// iOS URI path segment.
  final String iosPath;
}

/// Bounds for Baidu Maps search.
class BaiduMapsBounds {
  /// Creates a new [BaiduMapsBounds].
  const BaiduMapsBounds({
    required this.southWest,
    required this.northEast,
  });

  /// South-west coordinate of the search box.
  final Coordinate southWest;

  /// North-east coordinate of the search box.
  final Coordinate northEast;

  /// URI query value.
  String get value => '${southWest.latitude},${southWest.longitude},${northEast.latitude},${northEast.longitude}';
}

/// Shows a coordinate marker in Baidu Maps.
class BaiduMapsViewAction extends BaiduMaps implements IntentAppLinkAction, Fallbackable, MapViewAction {
  /// Creates a new [BaiduMapsViewAction].
  BaiduMapsViewAction({
    required this.coordinate,
    required this.coordType,
    required this.traffic,
    super.sourceApplication = _defaultSourceApplication,
    this.title,
    this.content,
    this.zoom,
  });

  /// Coordinate to mark.
  @override
  final Coordinate coordinate;

  /// Optional marker title.
  final String? title;

  /// Optional marker content text.
  final String? content;

  /// Optional zoom level.
  final int? zoom;

  /// Coordinate system of [coordinate].
  final BaiduMapsCoordType coordType;

  /// Whether to show real-time traffic.
  final bool traffic;

  Map<String, String> get _queryParameters => {
    'location': coordinate.toString(),
    'title': title ?? 'Pin',
    'content': content ?? 'Description',
    if (zoom != null) 'zoom': zoom!.toString(),
    'coord_type': coordType.value,
    if (traffic) 'traffic': 'on',
  };

  @override
  Uri get appLink => _baiduUri(
    'marker',
    _queryParameters,
    sourceApplication: sourceApplication,
    platformPrefix: 'ios',
  );

  @override
  AndroidIntentOption get androidIntentOptions => _androidIntentOptions(
    _baiduUri(
      'marker',
      _queryParameters,
      sourceApplication: sourceApplication,
      platformPrefix: 'andr',
    ),
  );

  @override
  Uri get fallbackLink => website;
}

/// Searches for places in Baidu Maps.
class BaiduMapsSearchAction extends BaiduMaps implements IntentAppLinkAction, Fallbackable, MapSearchAction {
  /// Creates a new [BaiduMapsSearchAction].
  BaiduMapsSearchAction({
    required this.query,
    required this.coordType,
    super.sourceApplication = _defaultSourceApplication,
    this.region,
    this.center,
    this.bounds,
    this.radius,
    this.zoom,
  });

  /// Search query.
  @override
  final String query;

  /// Optional city or region.
  final String? region;

  /// Optional search center coordinate.
  final Coordinate? center;

  /// Optional search bounds.
  final BaiduMapsBounds? bounds;

  /// Optional nearby-search radius in meters.
  final int? radius;

  /// Optional zoom level.
  final int? zoom;

  /// Coordinate system for [center] and [bounds].
  final BaiduMapsCoordType coordType;

  Map<String, String> get _queryParameters => {
    'query': query,
    if (region != null) 'region': region!,
    if (center != null) 'location': center!.toString(),
    if (bounds != null) 'bounds': bounds!.value,
    if (radius != null) 'radius': radius!.toString(),
    if (zoom != null) 'zoom': zoom!.toString(),
    'coord_type': coordType.value,
  };

  @override
  Uri get appLink => _baiduUri(
    'place/search',
    _queryParameters,
    sourceApplication: sourceApplication,
    platformPrefix: 'ios',
  );

  @override
  AndroidIntentOption get androidIntentOptions => _androidIntentOptions(
    _baiduUri(
      'place/search',
      _queryParameters,
      sourceApplication: sourceApplication,
      platformPrefix: 'andr',
    ),
  );

  @override
  Uri get fallbackLink => website;
}

/// Searches nearby places in Baidu Maps.
class BaiduMapsNearbySearchAction extends BaiduMaps implements IntentAppLinkAction, Fallbackable {
  /// Creates a new [BaiduMapsNearbySearchAction].
  BaiduMapsNearbySearchAction({
    required this.query,
    required this.coordType,
    super.sourceApplication = _defaultSourceApplication,
    this.center,
    this.radius,
  });

  /// Nearby search query.
  final String query;

  /// Optional search center coordinate.
  final Coordinate? center;

  /// Optional search radius in meters.
  final int? radius;

  /// Coordinate system for [center].
  final BaiduMapsCoordType coordType;

  @override
  Uri get appLink => _baiduUri(
    'nearbysearch',
    {
      'query': query,
      if (center != null) 'center': center!.toString(),
      if (radius != null) 'radius': radius!.toString(),
      'coord_type': coordType.value,
    },
    sourceApplication: sourceApplication,
    platformPrefix: 'ios',
  );

  @override
  AndroidIntentOption get androidIntentOptions => _androidIntentOptions(
    _baiduUri(
      'place/nearby',
      {
        'query': query,
        if (center != null) 'location': center!.toString(),
        if (radius != null) 'radius': radius!.toString(),
        'coord_type': coordType.value,
      },
      sourceApplication: sourceApplication,
      platformPrefix: 'andr',
    ),
  );

  @override
  Uri get fallbackLink => website;
}

/// Searches for a transit line in Baidu Maps.
class BaiduMapsLineAction extends BaiduMaps implements IntentAppLinkAction, Fallbackable {
  /// Creates a new [BaiduMapsLineAction].
  BaiduMapsLineAction({
    required this.name,
    String? region,
    this.zoom,
    super.sourceApplication = _defaultSourceApplication,
  }) : region = _validatedRegion(region);

  /// Transit line name.
  final String name;

  /// Optional city or region.
  final String? region;

  /// Optional zoom level.
  final int? zoom;

  Map<String, String> get _queryParameters => {
    'name': name,
    'region': region!,
    if (zoom != null) 'zoom': zoom!.toString(),
  };

  @override
  Uri get appLink => _baiduUri(
    'line',
    _queryParameters,
    sourceApplication: sourceApplication,
    platformPrefix: 'ios',
  );

  @override
  AndroidIntentOption get androidIntentOptions => _androidIntentOptions(
    _baiduUri(
      'line',
      _queryParameters,
      sourceApplication: sourceApplication,
      platformPrefix: 'andr',
    ),
  );

  @override
  Uri get fallbackLink => website;
}

/// Plans a route to a text destination in Baidu Maps.
class BaiduMapsDirectionsAction extends BaiduMaps implements IntentAppLinkAction, Fallbackable, MapDirectionsAction {
  /// Creates a new [BaiduMapsDirectionsAction].
  BaiduMapsDirectionsAction({
    required this.destination,
    required this.mode,
    required this.coordType,
    super.sourceApplication = _defaultSourceApplication,
    this.origin,
    this.region,
  });

  /// Destination address or place name.
  @override
  final String destination;

  /// Optional origin address or place name.
  final String? origin;

  /// Optional city or region.
  final String? region;

  /// Route travel mode.
  final BaiduMapsTravelMode mode;

  /// Coordinate system used by route planning.
  final BaiduMapsCoordType coordType;

  Map<String, String> get _queryParameters => {
    'origin': origin ?? _currentLocation,
    'destination': destination,
    if (region != null) 'region': region!,
    'mode': mode.value,
    'coord_type': coordType.value,
  };

  @override
  Uri get appLink => _baiduUri(
    'direction',
    _queryParameters,
    sourceApplication: sourceApplication,
    platformPrefix: 'ios',
  );

  @override
  AndroidIntentOption get androidIntentOptions => _androidIntentOptions(
    _baiduUri(
      'direction',
      _queryParameters,
      sourceApplication: sourceApplication,
      platformPrefix: 'andr',
    ),
  );

  @override
  Uri get fallbackLink => website;
}

/// Plans a route to coordinate destinations in Baidu Maps.
class BaiduMapsDirectionsWithCoordsAction extends BaiduMaps
    implements IntentAppLinkAction, Fallbackable, MapDirectionsWithCoordsAction {
  /// Creates a new [BaiduMapsDirectionsWithCoordsAction].
  BaiduMapsDirectionsWithCoordsAction({
    required this.destination,
    required this.mode,
    required this.coordType,
    super.sourceApplication = _defaultSourceApplication,
    this.origin,
    this.destinationTitle,
    this.originTitle,
    this.region,
  });

  /// Destination coordinate.
  @override
  final Coordinate destination;

  /// Optional origin coordinate.
  final Coordinate? origin;

  /// Optional destination display name.
  final String? destinationTitle;

  /// Optional origin display name.
  final String? originTitle;

  /// Optional city or region.
  final String? region;

  /// Route travel mode.
  final BaiduMapsTravelMode mode;

  /// Coordinate system used by route planning.
  final BaiduMapsCoordType coordType;

  Map<String, String> get _queryParameters => {
    'origin': origin != null ? _routePoint(origin!, originTitle) : originTitle ?? _currentLocation,
    'destination': _routePoint(destination, destinationTitle),
    if (region != null) 'region': region!,
    'mode': mode.value,
    'coord_type': coordType.value,
  };

  @override
  Uri get appLink => _baiduUri(
    'direction',
    _queryParameters,
    sourceApplication: sourceApplication,
    platformPrefix: 'ios',
  );

  @override
  AndroidIntentOption get androidIntentOptions => _androidIntentOptions(
    _baiduUri(
      'direction',
      _queryParameters,
      sourceApplication: sourceApplication,
      platformPrefix: 'andr',
    ),
  );

  @override
  Uri get fallbackLink => website;
}

/// Starts native turn-by-turn navigation in Baidu Maps.
class BaiduMapsNavigateAction extends BaiduMaps implements IntentAppLinkAction, Fallbackable {
  /// Creates a new [BaiduMapsNavigateAction].
  BaiduMapsNavigateAction({
    required this.destination,
    required this.mode,
    required this.coordType,
    this.destinationTitle,
    super.sourceApplication = _defaultSourceApplication,
  });

  /// Destination coordinate.
  final Coordinate destination;

  /// Optional destination display name.
  final String? destinationTitle;

  /// Native navigation mode.
  final BaiduMapsNavigationMode mode;

  /// Coordinate system of [destination].
  final BaiduMapsCoordType coordType;

  @override
  Uri get appLink => _navigationLink(mode.iosPath, platformPrefix: 'ios');

  @override
  AndroidIntentOption get androidIntentOptions => _androidIntentOptions(
    _navigationLink(mode.androidPath, platformPrefix: 'andr'),
  );

  @override
  Uri get fallbackLink => website;

  Uri _navigationLink(
    String path, {
    required String platformPrefix,
  }) => _baiduUri(
    path,
    {
      _navigationLocationKey: destination.toString(),
      if (platformPrefix == 'ios' && mode == BaiduMapsNavigationMode.driving)
        'query': destinationTitle ?? 'Destination',
      'coord_type': coordType.value,
    },
    sourceApplication: sourceApplication,
    platformPrefix: platformPrefix,
  );

  String get _navigationLocationKey {
    if (mode == BaiduMapsNavigationMode.driving) {
      return 'location';
    }
    return 'destination';
  }
}

Uri _baiduUri(
  String path,
  Map<String, String> parameters, {
  required String sourceApplication,
  required String platformPrefix,
}) => Uri(
  scheme: 'baidumap',
  host: 'map',
  path: path,
  queryParameters: {
    ...parameters,
    'src': '$platformPrefix.$sourceApplication',
  },
);

AndroidIntentOption _androidIntentOptions(Uri data) => AndroidIntentOption(
  action: 'action_view',
  data: data.toString(),
  package: 'com.baidu.BaiduMap',
  flags: const [_newTaskFlag],
);

String _routePoint(Coordinate coordinate, String? name) {
  final latLng = 'latlng:${coordinate.latitude},${coordinate.longitude}';
  if (name == null) {
    return latLng;
  }
  return 'name:$name|$latLng';
}

String _validatedSourceApplication(String sourceApplication) {
  if (sourceApplication.trim().isEmpty) {
    throw ArgumentError.value(
      sourceApplication,
      'sourceApplication',
      'must not be blank',
    );
  }
  return sourceApplication;
}

String _validatedRegion(String? region) {
  if (region == null || region.trim().isEmpty) {
    throw ArgumentError.value(region, 'region', 'must not be blank');
  }
  return region;
}
