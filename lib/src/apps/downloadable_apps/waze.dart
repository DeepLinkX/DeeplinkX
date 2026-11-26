import 'package:deeplink_x/src/src.dart';

/// Waze application.
///
/// Implements [DownloadableApp] with universal-link based actions for
/// iOS and Android as documented by Waze:
/// https://developers.google.com/waze/deeplinks
///
/// iOS query scheme in `LSApplicationQueriesSchemes`: `waze`.
/// Android visibility query: `<package android:name="com.waze" />`.
///
/// ```dart
/// await DeeplinkX().launchApp(Waze.open());
/// ```
///
/// [Provider guide](https://p-hatan.com/deeplink-x/apps/waze/).
class Waze extends App implements DownloadableApp, CatalogProvider {
  /// Creates a new [Waze] instance.
  Waze();

  /// Creates an action to open the Waze app (use with `launchApp`).
  factory Waze.open() => Waze();

  @override
  String get providerId => 'waze';

  /// App store actions to open Waze app page.
  @override
  List<StoreOpenAppPageAction> get storeActions => [
    PlayStore.openAppPage(packageName: 'com.waze'),
    IOSAppStore.openAppPage(appId: '323229106', appName: 'waze-navigation-live-traffic'),
  ];

  /// Android package of Waze.
  @override
  String get androidPackageName => 'com.waze';

  /// Custom URL scheme of Waze for installation checks.
  @override
  String get customScheme => 'waze';

  /// macOS not supported for Waze.
  @override
  String? macosBundleIdentifier;

  /// Supported platforms.
  @override
  List<PlatformType> get supportedPlatforms => [PlatformType.ios, PlatformType.android];

  /// Waze website.
  @override
  Uri get website => Uri.parse('https://www.waze.com');

  /// Creates an action to view a map centered on [coordinate].
  static WazeViewAction view({
    required Coordinate coordinate,
  }) => WazeViewAction(
    coordinate: coordinate,
  );

  /// Creates an action to search using [query].
  /// Note: No web fallback is provided for this action.
  static WazeSearchAction search({
    required String query,
  }) => WazeSearchAction(
    query: query,
  );

  /// Creates an action to navigate to [destination] with optional [zoom].
  static WazeDirectionsAction directions({
    required String destination,
    int? zoom,
  }) => WazeDirectionsAction(
    destination: destination,
    zoom: zoom,
  );

  /// Creates an action to navigate to [destination] coordinates with optional [zoom].
  static WazeDirectionsWithCoordsAction directionsWithCoords({
    required Coordinate destination,
    int? zoom,
  }) => WazeDirectionsWithCoordsAction(
    destination: destination,
    zoom: zoom,
  );
}

/// Waze view map action using universal link.
class WazeViewAction extends Waze implements UniversalLinkAppAction, Fallbackable, MapViewAction {
  /// Creates a new [WazeViewAction].
  WazeViewAction({
    required this.coordinate,
  });

  /// Map center coordinate.
  @override
  final Coordinate coordinate;

  @override
  Uri get universalLink => Uri(
    scheme: 'https',
    host: 'waze.com',
    path: 'ul',
    queryParameters: {
      'll': coordinate.toString(),
    },
  );

  @override
  Uri get fallbackLink => universalLink;
}

/// Waze search action using universal link. No web fallback provided.
class WazeSearchAction extends Waze implements UniversalLinkAppAction, MapSearchAction {
  /// Creates a new [WazeSearchAction].
  WazeSearchAction({
    required this.query,
  });

  /// Search query string (q).
  @override
  final String query;

  @override
  Uri get universalLink => Uri(
    scheme: 'https',
    host: 'waze.com',
    path: 'ul',
    queryParameters: {
      'q': query,
    },
  );
}

/// Waze directions action to a destination string.
class WazeDirectionsAction extends Waze implements UniversalLinkAppAction, Fallbackable, MapDirectionsAction {
  /// Creates a new [WazeDirectionsAction].
  WazeDirectionsAction({
    required this.destination,
    this.zoom,
  });

  /// Destination address or place (q).
  @override
  final String destination;

  /// Optional zoom (z) level.
  final int? zoom;

  @override
  Uri get universalLink => Uri(
    scheme: 'https',
    host: 'waze.com',
    path: 'ul',
    queryParameters: {
      'q': destination,
      'navigate': 'yes',
      if (zoom != null) 'z': zoom!.toString(),
    },
  );

  @override
  Uri get fallbackLink => universalLink;
}

/// Waze directions action to destination coordinates.
class WazeDirectionsWithCoordsAction extends Waze
    implements UniversalLinkAppAction, Fallbackable, MapDirectionsWithCoordsAction {
  /// Creates a new [WazeDirectionsWithCoordsAction].
  WazeDirectionsWithCoordsAction({
    required this.destination,
    this.zoom,
  });

  /// Destination coordinates (ll).
  @override
  final Coordinate destination;

  /// Optional zoom (z) level.
  final int? zoom;

  @override
  Uri get universalLink => Uri(
    scheme: 'https',
    host: 'waze.com',
    path: 'ul',
    queryParameters: {
      'll': destination.toString(),
      'navigate': 'yes',
      if (zoom != null) 'z': zoom!.toString(),
    },
  );

  @override
  Uri get fallbackLink => universalLink;
}
