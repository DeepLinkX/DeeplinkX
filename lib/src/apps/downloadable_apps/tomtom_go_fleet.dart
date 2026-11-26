import 'package:deeplink_x/src/src.dart';

const _newTaskFlag = 0x10000000;

/// TomTom GO Fleet app for Android.
///
/// Android visibility query: `<package android:name="com.tomtom.gplay.navapp.gofleet" />`.
///
/// ```dart
/// await DeeplinkX().launchApp(TomTomGoFleet.open());
/// ```
///
/// [Provider guide](https://p-hatan.com/deeplink-x/apps/tomtom-go-fleet/).
class TomTomGoFleet extends App implements DownloadableApp, CatalogProvider {
  /// Creates a new [TomTomGoFleet] instance.
  TomTomGoFleet();

  /// Creates an action to open TomTom Go Fleet.
  factory TomTomGoFleet.open() => TomTomGoFleet();

  @override
  String get providerId => 'tomtom_go_fleet';

  /// Google Play listing for TomTom GO Fleet.
  @override
  List<StoreOpenAppPageAction> get storeActions => [
    PlayStore.openAppPage(packageName: 'com.tomtom.gplay.navapp.gofleet'),
  ];

  /// Android package name.
  @override
  String get androidPackageName => 'com.tomtom.gplay.navapp.gofleet';

  /// Custom scheme.
  @override
  String? get customScheme => null;

  /// macOS is not supported.
  @override
  String? get macosBundleIdentifier => null;

  /// TomTom documents navigation intents for Android integration.
  @override
  List<PlatformType> get supportedPlatforms => [PlatformType.android];

  /// TomTom fleet website.
  @override
  Uri get website => Uri.parse('https://www.tomtom.com/solutions/fleet-management-logistics/');

  /// Creates an action that shows [coordinate] in TomTom Go Fleet.
  static TomTomGoFleetViewAction view({
    required Coordinate coordinate,
  }) => TomTomGoFleetViewAction(
    coordinate: coordinate,
  );

  /// Creates a coordinate navigation action.
  static TomTomGoFleetDirectionsWithCoordsAction directionsWithCoords({
    required Coordinate destination,
  }) => TomTomGoFleetDirectionsWithCoordsAction(
    destination: destination,
  );
}

/// Shows a coordinate in TomTom Go Fleet.
class TomTomGoFleetViewAction extends TomTomGoFleet implements IntentAppLinkAction, Fallbackable, MapViewAction {
  /// Creates a new [TomTomGoFleetViewAction].
  TomTomGoFleetViewAction({
    required this.coordinate,
  });

  /// Coordinate to display.
  @override
  final Coordinate coordinate;

  /// No unqualified link: the shared scheme requires a package-targeted intent.
  @override
  Uri? get appLink => null;

  @override
  AndroidIntentOption get androidIntentOptions => AndroidIntentOption(
    action: 'action_view',
    data: _geoUri(coordinate).toString(),
    package: androidPackageName,
    flags: const [_newTaskFlag],
  );

  @override
  Uri get fallbackLink => website;
}

/// Builds a coordinate route in TomTom Go Fleet.
class TomTomGoFleetDirectionsWithCoordsAction extends TomTomGoFleet
    implements IntentAppLinkAction, Fallbackable, MapDirectionsWithCoordsAction {
  /// Creates a new [TomTomGoFleetDirectionsWithCoordsAction].
  TomTomGoFleetDirectionsWithCoordsAction({
    required this.destination,
  });

  /// Destination coordinate.
  @override
  final Coordinate destination;

  /// No unqualified link: the shared scheme requires a package-targeted intent.
  @override
  Uri? get appLink => null;

  @override
  AndroidIntentOption get androidIntentOptions => AndroidIntentOption(
    action: 'action_view',
    data: _navigationData(destination),
    package: androidPackageName,
    flags: const [_newTaskFlag],
  );

  @override
  Uri get fallbackLink => website;
}

Uri _geoUri(Coordinate coordinate) => Uri.parse('geo:$coordinate');

String _navigationData(Coordinate destination) => 'google.navigation:q=$destination';
