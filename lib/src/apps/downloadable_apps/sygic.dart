import 'package:deeplink_x/src/src.dart';

/// Sygic GPS Navigation app (iOS and Android).
///
/// Implements the Sygic custom URI scheme documented by Sygic for launching
/// coordinates in view or navigation mode.
///
/// iOS query scheme in `LSApplicationQueriesSchemes`: `com.sygic.aura`.
/// Android visibility query: `<package android:name="com.sygic.aura" />`.
///
/// ```dart
/// await DeeplinkX().launchApp(Sygic.open());
/// ```
///
/// [Provider guide](https://p-hatan.com/deeplink-x/apps/sygic/).
class Sygic extends App implements DownloadableApp, CatalogProvider {
  /// Creates a new [Sygic] instance.
  Sygic();

  /// Creates an action to open the Sygic app (use with `launchApp`).
  factory Sygic.open() => Sygic();

  @override
  String get providerId => 'sygic';

  /// Store actions for Sygic GPS Navigation.
  @override
  List<StoreOpenAppPageAction> get storeActions => [
    PlayStore.openAppPage(packageName: 'com.sygic.aura'),
    IOSAppStore.openAppPage(appId: '585193266', appName: 'sygic-gps-navigation-offline'),
  ];

  /// Android package name.
  @override
  String get androidPackageName => 'com.sygic.aura';

  /// Custom scheme for install detection and deeplinks.
  @override
  String get customScheme => 'com.sygic.aura';

  /// macOS is not supported.
  @override
  String? get macosBundleIdentifier => null;

  /// Supported platforms (iOS and Android).
  @override
  List<PlatformType> get supportedPlatforms => [PlatformType.ios, PlatformType.android];

  /// Sygic website for general fallback.
  @override
  Uri get website => Uri.parse('https://www.sygic.com/gps-navigation');

  /// Creates an action that shows a coordinate on the map.
  static SygicViewAction view({
    required Coordinate coordinate,
  }) => SygicViewAction(
    coordinate: coordinate,
  );

  /// Creates an action that starts navigation to the [destination] coordinates.
  static SygicDirectionsWithCoordsAction directionsWithCoords({
    required Coordinate destination,
    SygicTransportMode mode = SygicTransportMode.drive,
  }) => SygicDirectionsWithCoordsAction(
    destination: destination,
    mode: mode,
  );
}

/// Sygic renders modes accepted by the coordinate URI.
enum SygicTransportMode {
  /// Driving navigation (default).
  drive('drive'),

  /// Walking navigation.
  walk('walk');

  /// Creates a new [SygicTransportMode].
  const SygicTransportMode(this.value);

  /// Value injected into the Sygic coordinate URI.
  final String value;
}

/// Sygic show coordinate action.
class SygicViewAction extends Sygic implements AppLinkAppAction, Fallbackable, MapViewAction {
  /// Creates a new [SygicViewAction].
  SygicViewAction({
    required this.coordinate,
  });

  /// Coordinate to show on the map.
  @override
  final Coordinate coordinate;

  @override
  Uri get appLink => Uri.parse(
    [
      'com.sygic.aura://coordinate',
      coordinate.longitude,
      coordinate.latitude,
      'show',
    ].join('|'),
  );

  @override
  Uri get fallbackLink => website;
}

/// Sygic turn-by-turn navigation action.
class SygicDirectionsWithCoordsAction extends Sygic
    implements AppLinkAppAction, Fallbackable, MapDirectionsWithCoordsAction {
  /// Creates a new [SygicDirectionsWithCoordsAction].
  SygicDirectionsWithCoordsAction({
    required this.destination,
    required this.mode,
  });

  /// Destination coordinate.
  @override
  final Coordinate destination;

  /// Selected transport mode.
  final SygicTransportMode mode;

  @override
  Uri get appLink => Uri.parse(
    [
      'com.sygic.aura://coordinate',
      destination.longitude,
      destination.latitude,
      mode.value,
    ].join('|'),
  );

  @override
  Uri get fallbackLink => website;
}
