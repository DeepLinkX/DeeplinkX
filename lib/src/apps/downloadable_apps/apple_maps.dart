import 'package:deeplink_x/src/src.dart';

/// Apple Maps application (iOS only).
///
/// Provides deeplink actions that mirror the native Maps URL scheme documented
/// by Apple: https://developer.apple.com/library/archive/featuredarticles/iPhoneURLScheme_Reference/MapLinks/MapLinks.html
///
/// iOS query scheme in `LSApplicationQueriesSchemes`: `maps`.
///
/// ```dart
/// await DeeplinkX().launchApp(AppleMaps.open());
/// ```
///
/// [Provider guide](https://p-hatan.com/deeplink-x/apps/apple-maps/).
class AppleMaps extends App implements DownloadableApp, CatalogProvider {
  /// Creates a new [AppleMaps] instance.
  AppleMaps();

  /// Creates an action to open the Apple Maps app (use with `launchApp`).
  factory AppleMaps.open() => AppleMaps();

  @override
  String get providerId => 'apple_maps';

  /// App store actions to open Apple Maps page (iOS only).
  @override
  List<StoreOpenAppPageAction> get storeActions => [
    IOSAppStore.openAppPage(appId: '915056765', appName: 'apple-maps'),
  ];

  /// Android not supported.
  @override
  String? get androidPackageName => null;

  /// Custom URL scheme for Apple Maps.
  @override
  String get customScheme => 'maps';

  /// macOS bundle identifier for Apple Maps.
  @override
  String? get macosBundleIdentifier => 'com.apple.Maps';

  /// Supported platforms list (iOS and macOS).
  @override
  List<PlatformType> get supportedPlatforms => [PlatformType.ios, PlatformType.macos];

  /// Apple Maps website for fallback.
  @override
  Uri get website => Uri.parse('https://maps.apple.com');

  /// Creates an action to view a map centered on [coordinate] (optional [zoom]).
  static AppleMapsViewAction view({
    required Coordinate coordinate,
    double? zoom,
  }) => AppleMapsViewAction(
    coordinate: coordinate,
    zoom: zoom,
  );

  /// Creates an action to search using [query].
  static AppleMapsSearchAction search({
    required String query,
  }) => AppleMapsSearchAction(
    query: query,
  );

  /// Creates an action to navigate to [destination] with optional [origin] and [mode].
  static AppleMapsDirectionsAction directions({
    required String destination,
    String? origin,
    AppleMapsTransportType? mode,
  }) => AppleMapsDirectionsAction(
    destination: destination,
    origin: origin,
    mode: mode,
  );

  /// Creates an action to navigate using coordinates.
  static AppleMapsDirectionsWithCoordsAction directionsWithCoords({
    required Coordinate destination,
    Coordinate? origin,
    AppleMapsTransportType? mode,
  }) => AppleMapsDirectionsWithCoordsAction(
    destination: destination,
    origin: origin,
    mode: mode,
  );

  /// Open a named pin.
  static AppleMapsOpenPlaceAction openPlace({required Coordinate coordinate, required String name}) {
    if (!coordinate.latitude.isFinite ||
        !coordinate.longitude.isFinite ||
        coordinate.latitude.abs() > 90 ||
        coordinate.longitude.abs() > 180 ||
        name.trim().isEmpty) {
      throw ArgumentError('Expected a valid coordinate and nonblank place name');
    }
    return AppleMapsOpenPlaceAction._(coordinate, name);
  }
}

/// Supported transport types for Apple Maps directions.
enum AppleMapsTransportType {
  /// Driving directions.
  driving('d'),

  /// Walking directions.
  walking('w'),

  /// Transit/ride share directions.
  transit('r');

  /// Creates a new [AppleMapsTransportType] instance.
  const AppleMapsTransportType(this.value);

  /// Parameter value used in URL queries.
  final String value;
}

/// Apple Maps search action using custom scheme.
class AppleMapsSearchAction extends AppleMaps implements AppLinkAppAction, Fallbackable, MapSearchAction {
  /// Creates a new [AppleMapsSearchAction].
  AppleMapsSearchAction({
    required this.query,
  });

  /// Search query.
  @override
  final String query;

  @override
  Uri get appLink => Uri(
    scheme: 'maps',
    queryParameters: {
      'q': query,
    },
  );

  @override
  Uri get fallbackLink => Uri(
    scheme: 'https',
    host: 'maps.apple.com',
    path: '/',
    queryParameters: {
      'q': query,
    },
  );
}

/// Apple Maps view action.
class AppleMapsViewAction extends AppleMaps implements AppLinkAppAction, Fallbackable, MapViewAction {
  /// Creates a new [AppleMapsViewAction].
  AppleMapsViewAction({
    required this.coordinate,
    this.zoom,
  });

  /// Map center coordinate.
  @override
  final Coordinate coordinate;

  /// Optional zoom.
  final double? zoom;

  @override
  Uri get appLink => Uri(
    scheme: 'maps',
    queryParameters: {
      'll': coordinate.toString(),
      if (zoom != null) 'z': zoom!.toString(),
    },
  );

  @override
  Uri get fallbackLink => Uri(
    scheme: 'https',
    host: 'maps.apple.com',
    path: '/',
    queryParameters: {
      'll': coordinate.toString(),
      if (zoom != null) 'z': zoom!.toString(),
    },
  );
}

/// Apple Maps directions action using addresses/place names.
class AppleMapsDirectionsAction extends AppleMaps implements AppLinkAppAction, Fallbackable, MapDirectionsAction {
  /// Creates a new [AppleMapsDirectionsAction].
  AppleMapsDirectionsAction({
    required this.destination,
    this.origin,
    this.mode,
  });

  /// Destination address or name.
  @override
  final String destination;

  /// Optional origin address or name.
  final String? origin;

  /// Optional transport type.
  final AppleMapsTransportType? mode;

  @override
  Uri get appLink => Uri(
    scheme: 'maps',
    queryParameters: {
      'daddr': destination,
      if (origin != null) 'saddr': origin,
      if (mode != null) 'dirflg': mode!.value,
    },
  );

  @override
  Uri get fallbackLink => Uri(
    scheme: 'https',
    host: 'maps.apple.com',
    path: '/',
    queryParameters: {
      'daddr': destination,
      if (origin != null) 'saddr': origin,
      if (mode != null) 'dirflg': mode!.value,
    },
  );
}

/// Apple Maps directions action using coordinates.
class AppleMapsDirectionsWithCoordsAction extends AppleMaps
    implements AppLinkAppAction, Fallbackable, MapDirectionsWithCoordsAction {
  /// Creates a new [AppleMapsDirectionsWithCoordsAction].
  AppleMapsDirectionsWithCoordsAction({
    required this.destination,
    this.origin,
    this.mode,
  });

  /// Destination coordinates.
  @override
  final Coordinate destination;

  /// Optional origin coordinates.
  final Coordinate? origin;

  /// Optional transport type.
  final AppleMapsTransportType? mode;

  @override
  Uri get appLink => Uri(
    scheme: 'maps',
    queryParameters: {
      'daddr': destination.toString(),
      if (origin != null) 'saddr': origin!.toString(),
      if (mode != null) 'dirflg': mode!.value,
    },
  );

  @override
  Uri get fallbackLink => Uri(
    scheme: 'https',
    host: 'maps.apple.com',
    path: '/',
    queryParameters: {
      'daddr': destination.toString(),
      if (origin != null) 'saddr': origin!.toString(),
      if (mode != null) 'dirflg': mode!.value,
    },
  );
}

/// A named Apple Maps pin with the same destination on the web.
final class AppleMapsOpenPlaceAction extends AppleMaps implements MapViewAction, UniversalLinkAppAction, Fallbackable {
  AppleMapsOpenPlaceAction._(this.coordinate, this.name);
  @override
  final Coordinate coordinate;

  /// Label on the pin.
  final String name;
  @override
  List<PlatformType> get supportedPlatforms => const [PlatformType.ios];
  @override
  Uri get universalLink => Uri.https('maps.apple.com', '/place', {'coordinate': coordinate.toString(), 'name': name});
  @override
  Uri get fallbackLink => universalLink;
}
