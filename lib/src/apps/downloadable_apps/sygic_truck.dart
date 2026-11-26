import 'package:deeplink_x/src/src.dart';

const _newTaskFlag = 0x10000000;

/// Sygic Truck & RV Navigation app for iOS and Android.
///
/// iOS query scheme in `LSApplicationQueriesSchemes`: `com.sygic.aura`.
/// Android visibility query: `<package android:name="com.sygic.truck" />`.
///
/// ```dart
/// await DeeplinkX().launchApp(SygicTruck.open());
/// ```
///
/// [Provider guide](https://p-hatan.com/deeplink-x/apps/sygic-truck/).
class SygicTruck extends App implements DownloadableApp, CatalogProvider {
  /// Creates a new [SygicTruck] instance.
  SygicTruck();

  /// Creates an action to open Sygic Truck.
  factory SygicTruck.open() => SygicTruck();

  @override
  String get providerId => 'sygic_truck';

  /// Store actions for Sygic Truck.
  @override
  List<StoreOpenAppPageAction> get storeActions => [
    PlayStore.openAppPage(packageName: 'com.sygic.truck'),
    IOSAppStore.openAppPage(appId: '992127700', appName: 'sygic-truck-rv-navigation'),
  ];

  /// Android package name.
  @override
  String get androidPackageName => 'com.sygic.truck';

  /// Custom scheme for install detection and deeplinks.
  @override
  String get customScheme => 'com.sygic.aura';

  /// macOS is not supported.
  @override
  String? get macosBundleIdentifier => null;

  /// Supported mobile platforms.
  @override
  List<PlatformType> get supportedPlatforms => [PlatformType.ios, PlatformType.android];

  /// Sygic Truck website.
  @override
  Uri get website => Uri.parse('https://www.sygic.com/truck-gps-navigation');

  /// Creates an action that shows [coordinate] in Sygic Truck.
  static SygicTruckViewAction view({
    required Coordinate coordinate,
  }) => SygicTruckViewAction(
    coordinate: coordinate,
  );

  /// Creates a coordinate navigation action.
  static SygicTruckDirectionsWithCoordsAction directionsWithCoords({
    required Coordinate destination,
  }) => SygicTruckDirectionsWithCoordsAction(
    destination: destination,
  );
}

/// Shows a coordinate in Sygic Truck.
class SygicTruckViewAction extends SygicTruck implements IntentAppLinkAction, Fallbackable, MapViewAction {
  /// Creates a new [SygicTruckViewAction].
  SygicTruckViewAction({
    required this.coordinate,
  });

  /// Coordinate to display.
  @override
  final Coordinate coordinate;

  @override
  Uri get appLink => _sygicTruckCoordinateUri(coordinate, 'show');

  @override
  AndroidIntentOption get androidIntentOptions => AndroidIntentOption(
    action: 'action_view',
    data: appLink.toString(),
    package: androidPackageName,
    flags: const [_newTaskFlag],
  );

  @override
  Uri get fallbackLink => website;
}

/// Builds a coordinate route in Sygic Truck.
class SygicTruckDirectionsWithCoordsAction extends SygicTruck
    implements IntentAppLinkAction, Fallbackable, MapDirectionsWithCoordsAction {
  /// Creates a new [SygicTruckDirectionsWithCoordsAction].
  SygicTruckDirectionsWithCoordsAction({
    required this.destination,
  });

  /// Destination coordinate.
  @override
  final Coordinate destination;

  @override
  Uri get appLink => _sygicTruckCoordinateUri(destination, 'drive');

  @override
  AndroidIntentOption get androidIntentOptions => AndroidIntentOption(
    action: 'action_view',
    data: appLink.toString(),
    package: androidPackageName,
    flags: const [_newTaskFlag],
  );

  @override
  Uri get fallbackLink => website;
}

Uri _sygicTruckCoordinateUri(Coordinate coordinate, String action) => Uri.parse(
  [
    'com.sygic.aura://coordinate',
    coordinate.longitude,
    coordinate.latitude,
    action,
  ].join('|'),
);
