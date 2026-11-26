import 'package:deeplink_x/src/src.dart';

/// Air Navigation Pro app (iOS and Android).
///
/// iOS query scheme in `LSApplicationQueriesSchemes`: `airnavpro`.
/// Android visibility query: `<package android:name="com.xample.airnavigation" />`.
///
/// ```dart
/// await DeeplinkX().launchApp(AirNavigationPro.open());
/// ```
///
/// [Provider guide](https://p-hatan.com/deeplink-x/apps/air-navigation-pro/).
class AirNavigationPro extends App implements DownloadableApp, CatalogProvider {
  /// Creates a new [AirNavigationPro] instance.
  AirNavigationPro();

  /// Creates an action to open Air Navigation Pro (use with `launchApp`).
  factory AirNavigationPro.open() => AirNavigationPro();

  @override
  String get providerId => 'air_navigation_pro';

  /// Store actions for Air Navigation Pro.
  @override
  List<StoreOpenAppPageAction> get storeActions => [
    PlayStore.openAppPage(packageName: 'com.xample.airnavigation'),
    IOSAppStore.openAppPage(appId: '301046057', appName: 'air-navigation-pro'),
  ];

  /// Android package name.
  @override
  String get androidPackageName => 'com.xample.airnavigation';

  /// Custom scheme for install detection and iOS deeplinks.
  @override
  String get customScheme => 'airnavpro';

  /// macOS is not supported.
  @override
  String? get macosBundleIdentifier => null;

  /// Supported platforms (iOS and Android).
  @override
  List<PlatformType> get supportedPlatforms => [PlatformType.ios, PlatformType.android];

  /// Air Navigation Pro website fallback.
  @override
  Uri get website => Uri.parse('https://airnavigation.aero/');

  /// Creates an action that opens the coordinate using Air Navigation Pro's direct-to URL.
  static AirNavigationProViewAction view({
    required Coordinate coordinate,
  }) => AirNavigationProViewAction(
    coordinate: coordinate,
  );

  /// Creates an action that opens Air Navigation Pro's direct-to flow.
  static AirNavigationProDirectToAction directTo({
    required Coordinate destination,
  }) => AirNavigationProDirectToAction(
    destination: destination,
  );

  /// Creates an action that starts directions to [destination].
  static AirNavigationProDirectToAction directionsWithCoords({
    required Coordinate destination,
  }) => directTo(
    destination: destination,
  );
}

String _airNavigationProLocation(Coordinate coordinate) => '${coordinate.latitude}_${coordinate.longitude},0.0';

Uri _airNavigationProAppLink(Coordinate coordinate) => Uri.parse('airnavpro://direct-to').replace(
  queryParameters: {
    'coordinates': 'wgs84-decimal',
    'location': _airNavigationProLocation(coordinate),
  },
);

Uri _airNavigationProWebLink(Coordinate coordinate) => Uri(
  scheme: 'https',
  host: 'airnavigation.aero',
  path: 'direct-to',
  queryParameters: {
    'coordinates': 'wgs84-decimal',
    'location': _airNavigationProLocation(coordinate),
  },
);

/// Air Navigation Pro view action.
class AirNavigationProViewAction extends AirNavigationPro
    implements IntentAppLinkAction, AppLinkAppAction, Fallbackable, MapViewAction {
  /// Creates a new [AirNavigationProViewAction].
  AirNavigationProViewAction({
    required this.coordinate,
  });

  /// Coordinate to open with Air Navigation Pro's direct-to flow.
  @override
  final Coordinate coordinate;

  @override
  Uri get appLink => _airNavigationProAppLink(coordinate);

  @override
  AndroidIntentOption get androidIntentOptions => AndroidIntentOption(
    action: 'action_view',
    data: fallbackLink.toString(),
    package: androidPackageName,
    flags: const [0x10000000],
  );

  @override
  Uri get fallbackLink => _airNavigationProWebLink(coordinate);
}

/// Air Navigation Pro direct-to action.
class AirNavigationProDirectToAction extends AirNavigationPro
    implements IntentAppLinkAction, AppLinkAppAction, Fallbackable, MapDirectionsWithCoordsAction {
  /// Creates a new [AirNavigationProDirectToAction].
  AirNavigationProDirectToAction({
    required this.destination,
  });

  /// Destination coordinate.
  @override
  final Coordinate destination;

  @override
  Uri get appLink => _airNavigationProAppLink(destination);

  @override
  AndroidIntentOption get androidIntentOptions => AndroidIntentOption(
    action: 'action_view',
    data: fallbackLink.toString(),
    package: androidPackageName,
    flags: const [0x10000000],
  );

  @override
  Uri get fallbackLink => _airNavigationProWebLink(destination);
}
