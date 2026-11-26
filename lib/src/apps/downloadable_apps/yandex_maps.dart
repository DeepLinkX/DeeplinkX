import 'package:deeplink_x/src/src.dart';

/// Yandex Maps app for iOS and Android.
///
/// Implements the public `yandexmaps` URI scheme documented by Yandex Maps.
///
/// iOS query scheme in `LSApplicationQueriesSchemes`: `yandexmaps`.
/// Android visibility query: `<package android:name="ru.yandex.yandexmaps" />`.
/// Include Android VIEW queries for `yandexmaps`.
///
/// ```dart
/// await DeeplinkX().launchApp(YandexMaps.open());
/// ```
///
/// [Provider guide](https://p-hatan.com/deeplink-x/apps/yandex-maps/).
class YandexMaps extends App implements DownloadableApp, CatalogProvider {
  /// Creates a new [YandexMaps] instance.
  YandexMaps();

  /// Creates an action to open the Yandex Maps app.
  factory YandexMaps.open() => YandexMaps();

  /// Opens the map with optional center, zoom, viewport, layer, and traffic.
  static YandexMapsOpenMapAction openMap({
    Coordinate? center,
    int? zoom,
    YandexMapsViewport? viewport,
    YandexMapsMapLayer layer = YandexMapsMapLayer.map,
    bool showTraffic = false,
  }) => YandexMapsOpenMapAction(
    center: center,
    zoom: zoom,
    viewport: viewport,
    layer: layer,
    showTraffic: showTraffic,
  );

  /// Creates an action to show a placemark at [coordinate].
  static YandexMapsViewAction view({
    required Coordinate coordinate,
    int? zoom,
    YandexMapsMapLayer layer = YandexMapsMapLayer.map,
    bool showTraffic = false,
  }) => YandexMapsViewAction(
    coordinate: coordinate,
    zoom: zoom,
    layer: layer,
    showTraffic: showTraffic,
  );

  /// Creates an action to search for [query].
  static YandexMapsSearchAction search({
    required String query,
    Coordinate? center,
    int? zoom,
    YandexMapsViewport? viewport,
    YandexMapsMapLayer layer = YandexMapsMapLayer.map,
    bool showTraffic = false,
  }) => YandexMapsSearchAction(
    query: query,
    center: center,
    zoom: zoom,
    viewport: viewport,
    layer: layer,
    showTraffic: showTraffic,
  );

  /// Creates an action to open an organization card by Yandex organization ID.
  static YandexMapsOrganizationAction organization({
    required String objectId,
  }) => YandexMapsOrganizationAction(
    objectId: objectId,
  );

  /// Creates an action for Yandex Maps' "What's here?" object card.
  static YandexMapsWhatIsHereAction whatIsHere({
    required Coordinate coordinate,
    int zoom = 17,
  }) => YandexMapsWhatIsHereAction(
    coordinate: coordinate,
    zoom: zoom,
  );

  /// Creates a coordinate-based directions action.
  static YandexMapsDirectionsWithCoordsAction directionsWithCoords({
    required Coordinate destination,
    Coordinate? origin,
    List<YandexMapsWaypoint> waypoints = const [],
    YandexMapsTravelMode mode = YandexMapsTravelMode.driving,
  }) => YandexMapsDirectionsWithCoordsAction(
    destination: destination,
    origin: origin,
    waypoints: waypoints,
    mode: mode,
  );

  /// Creates an action to show a panorama from [coordinate].
  static YandexMapsPanoramaAction panorama({
    required Coordinate coordinate,
    YandexMapsPanoramaDirection? direction,
    YandexMapsPanoramaSpan? span,
  }) => YandexMapsPanoramaAction(
    coordinate: coordinate,
    direction: direction,
    span: span,
  );

  @override
  String get providerId => 'yandex_maps';

  /// Store actions for Yandex Maps.
  @override
  List<StoreOpenAppPageAction> get storeActions => [
    PlayStore.openAppPage(packageName: 'ru.yandex.yandexmaps'),
    IOSAppStore.openAppPage(appId: '313877526', appName: 'yandex-maps-navigator'),
  ];

  /// Android package name.
  @override
  String get androidPackageName => 'ru.yandex.yandexmaps';

  /// Custom scheme for Yandex Maps.
  @override
  String get customScheme => 'yandexmaps';

  /// macOS is not supported.
  @override
  String? get macosBundleIdentifier => null;

  /// Supported mobile platforms.
  @override
  List<PlatformType> get supportedPlatforms => [PlatformType.ios, PlatformType.android];

  /// Yandex Maps website.
  @override
  Uri get website => Uri.parse('https://yandex.com/maps');
}

/// Map layer values supported by Yandex Maps launch URLs.
enum YandexMapsMapLayer {
  /// Standard map layer.
  map('map'),

  /// Satellite map layer.
  satellite('sat'),

  /// Hybrid map layer.
  hybrid('skl'),

  /// Public map layer.
  publicMap('pmap');

  /// Creates a layer value.
  const YandexMapsMapLayer(this.value);

  /// URI value for the layer.
  final String value;
}

/// Travel modes supported by Yandex Maps mobile route URLs.
enum YandexMapsTravelMode {
  /// Driving route.
  driving('auto'),

  /// Public transit route.
  transit('mt'),

  /// Walking route.
  walking('pd');

  /// Creates a route mode value.
  const YandexMapsTravelMode(this.value);

  /// URI value for the route mode.
  final String value;
}

/// Viewport size in degrees for Yandex Maps `spn`.
class YandexMapsViewport {
  /// Creates a viewport size.
  const YandexMapsViewport({
    required this.longitudeDelta,
    required this.latitudeDelta,
  });

  /// Longitudinal viewport size in degrees.
  final double longitudeDelta;

  /// Latitudinal viewport size in degrees.
  final double latitudeDelta;

  @override
  String toString() => '$longitudeDelta,$latitudeDelta';
}

/// A route waypoint for Yandex Maps coordinate directions.
class YandexMapsWaypoint {
  /// Creates a waypoint.
  const YandexMapsWaypoint({required this.coordinate});

  /// Waypoint coordinate.
  final Coordinate coordinate;
}

/// Panorama view direction in degrees.
class YandexMapsPanoramaDirection {
  /// Creates a panorama view direction.
  const YandexMapsPanoramaDirection({
    required this.azimuth,
    required this.elevation,
  });

  /// Direction azimuth.
  final double azimuth;

  /// Angle of elevation above the horizon.
  final double elevation;

  @override
  String toString() => '$azimuth,$elevation';
}

/// Panorama viewport size in degrees.
class YandexMapsPanoramaSpan {
  /// Creates a panorama viewport span.
  const YandexMapsPanoramaSpan({
    required this.horizontal,
    required this.vertical,
  });

  /// Horizontal viewport size.
  final double horizontal;

  /// Vertical viewport size.
  final double vertical;

  @override
  String toString() => '$horizontal,$vertical';
}

/// Opens Yandex Maps with optional map parameters.
class YandexMapsOpenMapAction extends YandexMaps implements IntentAppLinkAction, Fallbackable {
  /// Creates a Yandex Maps open-map action.
  YandexMapsOpenMapAction({
    this.center,
    this.zoom,
    this.viewport,
    this.layer = YandexMapsMapLayer.map,
    this.showTraffic = false,
  }) {
    _validateZoom(zoom);
    _validateViewport(viewport);
  }

  /// Optional map center.
  final Coordinate? center;

  /// Optional map zoom.
  final int? zoom;

  /// Optional viewport size.
  final YandexMapsViewport? viewport;

  /// Map layer.
  final YandexMapsMapLayer layer;

  /// Whether to show traffic.
  final bool showTraffic;

  Map<String, String> get _queryParameters => {
    if (center != null) 'll': _lngLat(center!),
    if (zoom != null) 'z': zoom!.toString(),
    if (viewport != null) 'spn': viewport!.toString(),
    'l': _layerValue(layer, showTraffic),
  };

  @override
  Uri get appLink => _mapUri(_queryParameters);

  @override
  AndroidIntentOption get androidIntentOptions => _androidIntentOptions(this);

  @override
  Uri get fallbackLink => _webMapUri(
    _queryParameters,
    layer: layer,
    showTraffic: showTraffic,
  );
}

/// Shows a Yandex Maps placemark at a coordinate.
class YandexMapsViewAction extends YandexMaps implements IntentAppLinkAction, Fallbackable, MapViewAction {
  /// Creates a Yandex Maps view action.
  YandexMapsViewAction({
    required this.coordinate,
    this.zoom,
    this.layer = YandexMapsMapLayer.map,
    this.showTraffic = false,
  }) {
    _validateZoom(zoom);
  }

  /// Coordinate to display as a placemark.
  @override
  final Coordinate coordinate;

  /// Optional map zoom.
  final int? zoom;

  /// Map layer.
  final YandexMapsMapLayer layer;

  /// Whether to show traffic.
  final bool showTraffic;

  Map<String, String> get _queryParameters => {
    'pt': _lngLat(coordinate),
    if (zoom != null) 'z': zoom!.toString(),
    'l': _layerValue(layer, showTraffic),
  };

  @override
  Uri get appLink => _mapUri(_queryParameters, host: 'maps.yandex.ru');

  @override
  AndroidIntentOption get androidIntentOptions => _androidIntentOptions(this);

  @override
  Uri get fallbackLink => _webMapUri(
    _queryParameters,
    layer: layer,
    showTraffic: showTraffic,
  );
}

/// Searches Yandex Maps for a text query.
class YandexMapsSearchAction extends YandexMaps implements IntentAppLinkAction, Fallbackable, MapSearchAction {
  /// Creates a Yandex Maps search action.
  YandexMapsSearchAction({
    required this.query,
    this.center,
    this.zoom,
    this.viewport,
    this.layer = YandexMapsMapLayer.map,
    this.showTraffic = false,
  }) {
    _validateZoom(zoom);
    _validateViewport(viewport);
  }

  /// Search query.
  @override
  final String query;

  /// Optional search area center.
  final Coordinate? center;

  /// Optional map zoom.
  final int? zoom;

  /// Optional viewport size.
  final YandexMapsViewport? viewport;

  /// Map layer.
  final YandexMapsMapLayer layer;

  /// Whether to show traffic.
  final bool showTraffic;

  Map<String, String> get _queryParameters => {
    if (center != null) 'll': _lngLat(center!),
    if (zoom != null) 'z': zoom!.toString(),
    if (viewport != null) 'spn': viewport!.toString(),
    'text': query,
    'l': _layerValue(layer, showTraffic),
  };

  @override
  Uri get appLink => _mapUri(_queryParameters);

  @override
  AndroidIntentOption get androidIntentOptions => _androidIntentOptions(this);

  @override
  Uri get fallbackLink => _webMapUri(
    _queryParameters,
    layer: layer,
    showTraffic: showTraffic,
  );
}

/// Opens a Yandex Maps organization card.
class YandexMapsOrganizationAction extends YandexMaps implements IntentAppLinkAction, Fallbackable {
  /// Creates a Yandex Maps organization action.
  YandexMapsOrganizationAction({
    required this.objectId,
  }) {
    if (!RegExp(r'^\d+$').hasMatch(objectId)) {
      throw ArgumentError.value(
        objectId,
        'objectId',
        'must contain only digits',
      );
    }
  }

  /// Yandex organization ID.
  final String objectId;

  Map<String, String> get _queryParameters => {'oid': objectId};

  @override
  Uri get appLink => _mapUri(_queryParameters);

  @override
  AndroidIntentOption get androidIntentOptions => _androidIntentOptions(this);

  @override
  Uri get fallbackLink => Uri(
    scheme: 'https',
    host: 'yandex.com',
    pathSegments: ['maps', 'org', objectId],
  );
}

/// Opens the object card for a coordinate using "What's here?".
class YandexMapsWhatIsHereAction extends YandexMaps implements IntentAppLinkAction, Fallbackable {
  /// Creates a Yandex Maps "What's here?" action.
  YandexMapsWhatIsHereAction({
    required this.coordinate,
    required this.zoom,
  }) {
    _validateZoom(zoom);
  }

  /// Object coordinate.
  final Coordinate coordinate;

  /// Map zoom.
  final int zoom;

  Map<String, String> get _queryParameters => {
    'whatshere[point]': _lngLat(coordinate),
    'whatshere[zoom]': zoom.toString(),
  };

  @override
  Uri get appLink => _rootUri(_queryParameters);

  @override
  AndroidIntentOption get androidIntentOptions => _androidIntentOptions(this);

  @override
  Uri get fallbackLink => _webMapUri(_queryParameters);
}

/// Builds a coordinate route in Yandex Maps.
class YandexMapsDirectionsWithCoordsAction extends YandexMaps
    implements IntentAppLinkAction, Fallbackable, MapDirectionsWithCoordsAction {
  /// Creates a Yandex Maps coordinate directions action.
  YandexMapsDirectionsWithCoordsAction({
    required this.destination,
    this.origin,
    this.waypoints = const [],
    this.mode = YandexMapsTravelMode.driving,
  });

  /// Destination coordinate.
  @override
  final Coordinate destination;

  /// Optional origin coordinate.
  final Coordinate? origin;

  /// Optional route waypoints.
  final List<YandexMapsWaypoint> waypoints;

  /// Route travel mode.
  final YandexMapsTravelMode mode;

  Map<String, String> get _queryParameters => {
    'rtext': [
      if (origin != null) _latLng(origin!) else '',
      for (final waypoint in waypoints) _latLng(waypoint.coordinate),
      _latLng(destination),
    ].join('~'),
    'rtt': mode.value,
  };

  @override
  Uri get appLink => _mapUri(_queryParameters);

  @override
  AndroidIntentOption get androidIntentOptions => _androidIntentOptions(this);

  @override
  Uri get fallbackLink => _webMapUri(_queryParameters);
}

/// Opens a Yandex Maps panorama from a coordinate.
class YandexMapsPanoramaAction extends YandexMaps implements IntentAppLinkAction, Fallbackable {
  /// Creates a Yandex Maps panorama action.
  YandexMapsPanoramaAction({
    required this.coordinate,
    this.direction,
    this.span,
  }) {
    _validatePanoramaDirection(direction);
    _validatePanoramaSpan(span);
  }

  /// Panorama coordinate.
  final Coordinate coordinate;

  /// Optional panorama direction.
  final YandexMapsPanoramaDirection? direction;

  /// Optional panorama viewport span.
  final YandexMapsPanoramaSpan? span;

  Map<String, String> get _queryParameters => {
    'panorama[point]': _lngLat(coordinate),
    if (direction != null) 'panorama[direction]': direction!.toString(),
    if (span != null) 'panorama[span]': span!.toString(),
  };

  @override
  Uri get appLink => _rootUri(_queryParameters);

  @override
  AndroidIntentOption get androidIntentOptions => _androidIntentOptions(this);

  @override
  Uri get fallbackLink => _webMapUri(_queryParameters);
}

String _lngLat(Coordinate coordinate) => '${coordinate.longitude},${coordinate.latitude}';

String _latLng(Coordinate coordinate) => coordinate.toString();

String _layerValue(YandexMapsMapLayer layer, bool showTraffic) => showTraffic ? '${layer.value},trf' : layer.value;

Uri _mapUri(
  Map<String, String> queryParameters, {
  String host = 'maps.yandex.com',
}) => Uri(
  scheme: 'yandexmaps',
  host: host,
  path: '/',
  queryParameters: queryParameters,
);

Uri _rootUri(Map<String, String> queryParameters) =>
    Uri.parse('yandexmaps://').replace(queryParameters: queryParameters);

Uri _webMapUri(
  Map<String, String> queryParameters, {
  YandexMapsMapLayer? layer,
  bool showTraffic = false,
}) {
  final webQueryParameters = {
    ...queryParameters,
    if (layer != null)
      'l': _layerValue(
        layer == YandexMapsMapLayer.publicMap ? YandexMapsMapLayer.map : layer,
        showTraffic,
      ),
  };

  return Uri(
    scheme: 'https',
    host: 'yandex.com',
    path: 'maps/',
    queryParameters: webQueryParameters,
  );
}

AndroidIntentOption _androidIntentOptions(IntentAppLinkAction action) => AndroidIntentOption(
  action: 'action_view',
  data: action.appLink.toString(),
  package: 'ru.yandex.yandexmaps',
  flags: const [0x10000000],
);

void _validateZoom(int? zoom) {
  if (zoom != null && (zoom < 1 || zoom > 18)) {
    throw ArgumentError.value(
      zoom,
      'zoom',
      'must be between 1 and 18 for Yandex Maps mobile URLs',
    );
  }
}

void _validateViewport(YandexMapsViewport? viewport) {
  if (viewport == null) {
    return;
  }
  if (!_isPositiveFinite(viewport.longitudeDelta) || !_isPositiveFinite(viewport.latitudeDelta)) {
    throw ArgumentError.value(
      viewport,
      'viewport',
      'longitudeDelta and latitudeDelta must be positive finite values',
    );
  }
}

void _validatePanoramaDirection(YandexMapsPanoramaDirection? direction) {
  if (direction == null) {
    return;
  }
  if (!_isAngle(direction.azimuth) || !_isAngle(direction.elevation)) {
    throw ArgumentError.value(
      direction,
      'direction',
      'azimuth and elevation must be finite values between 0 and 360',
    );
  }
}

void _validatePanoramaSpan(YandexMapsPanoramaSpan? span) {
  if (span == null) {
    return;
  }
  if (!_isPositiveFinite(span.horizontal) || !_isPositiveFinite(span.vertical)) {
    throw ArgumentError.value(
      span,
      'span',
      'horizontal and vertical must be positive finite values',
    );
  }
}

bool _isPositiveFinite(double value) => value.isFinite && value > 0;

bool _isAngle(double value) => value.isFinite && value >= 0 && value <= 360;
