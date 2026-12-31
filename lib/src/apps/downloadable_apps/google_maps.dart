import 'package:deeplink_x/src/src.dart';

/// Google Maps application.
///
/// This class implements the [DownloadableApp] interface to provide capabilities
/// for interacting with the Google Maps app on various platforms.
///
/// iOS query scheme in `LSApplicationQueriesSchemes`: `comgooglemaps`.
/// Android visibility query: `<package android:name="com.google.android.apps.maps" />`.
///
/// ```dart
/// await DeeplinkX().launchApp(GoogleMaps.open());
/// ```
///
/// [Provider guide](https://p-hatan.com/deeplink-x/apps/google-maps/).
class GoogleMaps extends App implements DownloadableApp, CatalogProvider {
  /// Creates a new [GoogleMaps] instance.
  GoogleMaps();

  /// Creates an action to open the Google Maps app.
  ///
  /// Returns a [GoogleMaps] instance that can be used to open the Google Maps app.
  factory GoogleMaps.open() => GoogleMaps();

  @override
  String get providerId => 'google_maps';

  /// A list of actions to open the Google Maps app's page in various app stores.
  @override
  List<StoreOpenAppPageAction> get storeActions => [
    PlayStore.openAppPage(packageName: 'com.google.android.apps.maps'),
    IOSAppStore.openAppPage(appId: '585027354', appName: 'google-maps'),
  ];

  /// The Android package name for the Google Maps app.
  @override
  String get androidPackageName => 'com.google.android.apps.maps';

  /// The custom URL scheme for the Google Maps app.
  @override
  String get customScheme => 'comgooglemaps';

  /// The MacOS bundle identifier for the Google Maps app.
  @override
  String? macosBundleIdentifier;

  /// The platforms that the Google Maps app supports.
  @override
  List<PlatformType> get supportedPlatforms => [PlatformType.ios, PlatformType.android];

  /// The web URL for Google Maps.
  @override
  Uri get website => Uri.parse('https://maps.google.com');

  /// Creates an action to display a map centered on [coordinate].
  ///
  /// Parameters:
  /// - [coordinate]: The latitude and longitude to center the map on.
  /// - [zoom]: Optional zoom level between 0 and 21.
  ///
  /// Returns a [GoogleMapsViewAction] instance that can be used to display
  /// a map at the specified coordinates in the Google Maps app.
  static GoogleMapsViewAction view({
    required Coordinate coordinate,
    double? zoom,
  }) => GoogleMapsViewAction(
    coordinate: coordinate,
    zoom: zoom,
  );

  /// Creates an action to search for a location in the Google Maps app.
  ///
  /// Parameters:
  /// - [query]: The search query or coordinates to use.
  ///
  /// Returns a [GoogleMapsSearchAction] instance that can be used to search
  /// for a location in the Google Maps app.
  static GoogleMapsSearchAction search({
    required String query,
  }) => GoogleMapsSearchAction(
    query: query,
  );

  /// Creates an action to get directions to [destination].
  ///
  /// Parameters:
  /// - [destination]: The destination address or place name.
  /// - [origin]: Optional starting point address or place name.
  /// - [mode]: Optional [GoogleMapsTravelMode] for the route.
  ///
  /// Returns a [GoogleMapsDirectionsAction] instance that can be used to
  /// display directions in the Google Maps app.
  static GoogleMapsDirectionsAction directions({
    required String destination,
    String? origin,
    GoogleMapsTravelMode? mode,
  }) => GoogleMapsDirectionsAction(
    destination: destination,
    origin: origin,
    mode: mode,
  );

  /// Creates an action to get directions using coordinates.
  ///
  /// Parameters:
  /// - [destination]: The destination coordinates.
  /// - [origin]: Optional starting point coordinates.
  /// - [mode]: Optional [GoogleMapsTravelMode] for the route.
  ///
  /// Returns a [GoogleMapsDirectionsWithCoordsAction] instance that can be used
  /// to display directions in the Google Maps app.
  static GoogleMapsDirectionsWithCoordsAction directionsWithCoords({
    required Coordinate destination,
    Coordinate? origin,
    GoogleMapsTravelMode? mode,
  }) => GoogleMapsDirectionsWithCoordsAction(
    destination: destination,
    origin: origin,
    mode: mode,
  );

  /// Get directions with stops.
  static GoogleMapsDirectionsWithStopsAction directionsWithStops({
    required String destination,
    required List<String> stops,
    String? origin,
    GoogleMapsTravelMode? mode,
  }) {
    if (destination.trim().isEmpty) {
      throw ArgumentError('A destination is required.');
    }
    if (stops.isEmpty ||
        stops.length > 3 ||
        stops.any((s) => s.trim().isEmpty || s.contains('|')) ||
        (origin != null && origin.trim().isEmpty)) {
      throw ArgumentError('Provide one to three stops without pipe characters and a nonblank origin.');
    }
    final uri = Uri.https('www.google.com', '/maps/dir/', {
      'api': '1',
      'destination': destination,
      'waypoints': stops.join('|'),
      'origin': ?origin,
      'travelmode': ?mode?.value,
    });
    if (uri.toString().length > 2048) {
      throw ArgumentError('Google Maps URLs must fit in 2048 characters.');
    }
    return GoogleMapsDirectionsWithStopsAction._(destination, uri);
  }

  /// Navigate or preview a route.
  static GoogleMapsNavigateAction navigate({required String destination, GoogleMapsTravelMode? mode}) {
    if (destination.trim().isEmpty) {
      throw ArgumentError('A destination is required.');
    }

    final uri = Uri.https('www.google.com', '/maps/dir/', {
      'api': '1',
      'destination': destination,
      'dir_action': 'navigate',
      'travelmode': ?mode?.value,
    });
    if (uri.toString().length > 2048) {
      throw ArgumentError('Google Maps URLs must fit in 2048 characters.');
    }
    return GoogleMapsNavigateAction._(destination, uri);
  }
}

/// Travel modes supported by Google Maps directions.
enum GoogleMapsTravelMode {
  /// Driving route.
  driving('driving'),

  /// Walking route.
  walking('walking'),

  /// Bicycling route.
  bicycling('bicycling'),

  /// Public transit route.
  transit('transit');

  /// Creates a new [GoogleMapsTravelMode] instance.
  const GoogleMapsTravelMode(this.value);

  /// The value of the travel mode.
  final String value;
}

/// An action to search for a location in the Google Maps app.
///
/// This class extends [GoogleMaps] and implements multiple interfaces to provide
/// comprehensive functionality for searching with fallback support.
class GoogleMapsSearchAction extends GoogleMaps
    implements IntentAppLinkAction, AppLinkAppAction, Fallbackable, MapSearchAction {
  /// Creates a new [GoogleMapsSearchAction] instance.
  ///
  /// Parameters:
  /// - [query]: The search query or coordinates to use.
  GoogleMapsSearchAction({
    required this.query,
  });

  /// The search query.
  @override
  final String query;

  @override
  Uri get appLink => Uri(
    scheme: 'comgooglemaps',
    queryParameters: {'q': query},
  );

  @override
  AndroidIntentOption get androidIntentOptions => AndroidIntentOption(
    action: 'action_view',
    data: Uri(
      scheme: 'geo',
      host: '0,0',
      queryParameters: {'q': query},
    ).toString(),
    package: androidPackageName,
    flags: const [0x10000000],
  );

  @override
  Uri get fallbackLink => Uri(
    scheme: 'https',
    host: 'www.google.com',
    path: 'maps/search/',
    queryParameters: {
      'api': '1',
      'query': query,
    },
  );
}

/// An action to display a map centered on specific coordinates.
class GoogleMapsViewAction extends GoogleMaps
    implements IntentAppLinkAction, AppLinkAppAction, Fallbackable, MapViewAction {
  /// Creates a new [GoogleMapsViewAction] instance.
  GoogleMapsViewAction({
    required this.coordinate,
    this.zoom,
  });

  /// Coordinate to center the map on.
  @override
  final Coordinate coordinate;

  /// Optional zoom level.
  final double? zoom;

  @override
  Uri get appLink => Uri(
    scheme: 'comgooglemaps',
    queryParameters: {
      'center': coordinate.toString(),
      if (zoom != null) 'zoom': zoom!.toString(),
    },
  );

  @override
  AndroidIntentOption get androidIntentOptions => AndroidIntentOption(
    action: 'action_view',
    data: Uri(
      scheme: 'geo',
      path: '${coordinate.latitude},${coordinate.longitude}',
      queryParameters: {
        if (zoom != null) 'z': zoom!.toString(),
      },
    ).toString(),
    package: androidPackageName,
    flags: const [0x10000000],
  );

  @override
  Uri get fallbackLink => Uri(
    scheme: 'https',
    host: 'www.google.com',
    path: 'maps/@',
    queryParameters: {
      'api': '1',
      'map_action': 'map',
      'center': coordinate.toString(),
      'zoom': (zoom ?? 14).toString(),
    },
  );
}

/// An action to get directions using addresses or place IDs.
class GoogleMapsDirectionsAction extends GoogleMaps
    implements IntentAppLinkAction, AppLinkAppAction, Fallbackable, MapDirectionsAction {
  /// Creates a new [GoogleMapsDirectionsAction] instance.
  GoogleMapsDirectionsAction({
    required this.destination,
    this.origin,
    this.mode,
  });

  /// Destination address or place name.
  @override
  final String destination;

  /// Optional origin address or place name.
  final String? origin;

  /// Optional travel mode.
  final GoogleMapsTravelMode? mode;

  @override
  Uri get appLink => Uri(
    scheme: 'comgooglemaps',
    queryParameters: {
      'daddr': destination,
      if (origin != null) 'saddr': origin,
      if (mode != null) 'directionsmode': mode!.value,
    },
  );

  @override
  AndroidIntentOption get androidIntentOptions => AndroidIntentOption(
    action: 'action_view',
    data: Uri(
      scheme: 'https',
      host: 'www.google.com',
      path: 'maps/dir/',
      queryParameters: {
        'api': '1',
        'destination': destination,
        if (origin != null) 'origin': origin,
        if (mode != null) 'travelmode': mode!.value,
      },
    ).toString(),
    package: androidPackageName,
    flags: const [0x10000000],
  );

  @override
  Uri get fallbackLink => Uri(
    scheme: 'https',
    host: 'www.google.com',
    path: 'maps/dir/',
    queryParameters: {
      'api': '1',
      'destination': destination,
      if (origin != null) 'origin': origin,
      if (mode != null) 'travelmode': mode!.value,
    },
  );
}

/// An action to get directions using coordinates.
class GoogleMapsDirectionsWithCoordsAction extends GoogleMaps
    implements IntentAppLinkAction, AppLinkAppAction, Fallbackable, MapDirectionsWithCoordsAction {
  /// Creates a new [GoogleMapsDirectionsWithCoordsAction] instance.
  GoogleMapsDirectionsWithCoordsAction({
    required this.destination,
    this.origin,
    this.mode,
  });

  /// Destination coordinates.
  @override
  final Coordinate destination;

  /// Optional origin coordinates.
  final Coordinate? origin;

  /// Optional travel mode.
  final GoogleMapsTravelMode? mode;

  @override
  Uri get appLink => Uri(
    scheme: 'comgooglemaps',
    queryParameters: {
      'daddr': destination.toString(),
      if (origin != null) 'saddr': origin.toString(),
      if (mode != null) 'directionsmode': mode!.value,
    },
  );

  @override
  AndroidIntentOption get androidIntentOptions => AndroidIntentOption(
    action: 'action_view',
    data: Uri(
      scheme: 'https',
      host: 'www.google.com',
      path: 'maps/dir/',
      queryParameters: {
        'api': '1',
        'destination': destination.toString(),
        if (origin != null) 'origin': origin.toString(),
        if (mode != null) 'travelmode': mode!.value,
      },
    ).toString(),
    package: androidPackageName,
    flags: const [0x10000000],
  );

  @override
  Uri get fallbackLink => Uri(
    scheme: 'https',
    host: 'www.google.com',
    path: 'maps/dir/',
    queryParameters: {
      'api': '1',
      'destination': destination.toString(),
      if (origin != null) 'origin': origin.toString(),
      if (mode != null) 'travelmode': mode!.value,
    },
  );
}

/// Get directions with stops using the Google Maps directions URL.
final class GoogleMapsDirectionsWithStopsAction extends GoogleMaps
    implements MapDirectionsAction, IntentAppLinkAction, Fallbackable {
  GoogleMapsDirectionsWithStopsAction._(this.destination, this.fallbackLink);
  @override
  final String destination;
  @override
  final Uri fallbackLink;
  @override
  AndroidIntentOption get androidIntentOptions => AndroidIntentOption(
    action: 'android.intent.action.VIEW',
    package: androidPackageName,
    data: fallbackLink.toString(),
  );
  @override
  Uri get appLink => fallbackLink;
}

/// Navigate or preview a route using the Google Maps directions URL.
final class GoogleMapsNavigateAction extends GoogleMaps
    implements MapDirectionsAction, IntentAppLinkAction, Fallbackable {
  GoogleMapsNavigateAction._(this.destination, this.fallbackLink);
  @override
  final String destination;
  @override
  final Uri fallbackLink;
  @override
  AndroidIntentOption get androidIntentOptions => AndroidIntentOption(
    action: 'android.intent.action.VIEW',
    package: androidPackageName,
    data: fallbackLink.toString(),
  );
  @override
  Uri get appLink => fallbackLink;
}
