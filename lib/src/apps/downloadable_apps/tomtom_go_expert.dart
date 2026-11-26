import 'package:deeplink_x/src/src.dart';

const _newTaskFlag = 0x10000000;

/// TomTom GO Expert app and navigation actions.
///
/// iOS query scheme in `LSApplicationQueriesSchemes`: `tomtomgo`.
/// Android visibility query: `<package android:name="com.tomtom.gplay.navapp" />`.
///
/// ```dart
/// await DeeplinkX().launchApp(TomTomGoExpert.open());
/// ```
///
/// [Provider guide](https://p-hatan.com/deeplink-x/apps/tomtom-go-expert/).
class TomTomGoExpert extends App implements DownloadableApp, CatalogProvider {
  /// Creates a new [TomTomGoExpert] instance.
  TomTomGoExpert();

  /// Creates an action to open TomTom GO Expert.
  factory TomTomGoExpert.open() => TomTomGoExpert();

  @override
  String get providerId => 'tomtom_go_expert';

  /// Store actions for TomTom GO Expert.
  @override
  List<StoreOpenAppPageAction> get storeActions => [
    PlayStore.openAppPage(packageName: 'com.tomtom.gplay.navapp'),
    IOSAppStore.openAppPage(appId: '884963367', appName: 'tomtom-go-expert-truck-gps'),
  ];

  /// Android package name.
  @override
  String get androidPackageName => 'com.tomtom.gplay.navapp';

  /// iOS query scheme.
  @override
  String get customScheme => 'tomtomgo';

  /// macOS is not supported.
  @override
  String? get macosBundleIdentifier => null;

  /// Supported native platforms.
  @override
  List<PlatformType> get supportedPlatforms => [PlatformType.ios, PlatformType.android];

  /// TomTom GO Expert website.
  @override
  Uri get website => Uri.parse('https://www.tomtom.com/navigation/mobile-apps/go-expert-app/');

  /// Creates a view action for [coordinate].
  ///
  /// On iOS the view action opens the navigation endpoint.
  static TomTomGoExpertViewAction view({
    required Coordinate coordinate,
    String? title,
  }) => TomTomGoExpertViewAction(
    coordinate: coordinate,
    title: title,
  );

  /// Creates an coordinate navigation action.
  ///
  /// The generated links are proposals, not a verified provider contract.
  static TomTomGoExpertDirectionsWithCoordsAction directionsWithCoords({
    required Coordinate destination,
  }) => TomTomGoExpertDirectionsWithCoordsAction(
    destination: destination,
  );
}

/// Coordinate view action for TomTom GO Expert.
class TomTomGoExpertViewAction extends TomTomGoExpert implements IntentAppLinkAction, Fallbackable, MapViewAction {
  /// Creates a new [TomTomGoExpertViewAction].
  TomTomGoExpertViewAction({
    required this.coordinate,
    this.title,
  });

  /// Coordinate to display.
  @override
  final Coordinate coordinate;

  /// Optional marker title for Android.
  final String? title;

  @override
  Uri get appLink => _tomTomNavigateUri(coordinate);

  @override
  AndroidIntentOption get androidIntentOptions => AndroidIntentOption(
    action: 'action_view',
    data: _geoUri(coordinate, title).toString(),
    package: androidPackageName,
    flags: const [_newTaskFlag],
  );

  @override
  Uri get fallbackLink => website;
}

/// Coordinate navigation action for TomTom GO Expert.
class TomTomGoExpertDirectionsWithCoordsAction extends TomTomGoExpert
    implements IntentAppLinkAction, Fallbackable, MapDirectionsWithCoordsAction {
  /// Creates a new [TomTomGoExpertDirectionsWithCoordsAction].
  TomTomGoExpertDirectionsWithCoordsAction({
    required this.destination,
  });

  /// Destination coordinate.
  @override
  final Coordinate destination;

  @override
  Uri get appLink => _tomTomNavigateUri(destination);

  @override
  AndroidIntentOption get androidIntentOptions => AndroidIntentOption(
    action: 'action_view',
    data: 'google.navigation:q=${destination.toString()}',
    package: androidPackageName,
    flags: const [_newTaskFlag],
  );

  @override
  Uri get fallbackLink => website;
}

Uri _tomTomNavigateUri(Coordinate coordinate) => Uri(
  scheme: 'tomtomgo',
  host: 'x-callback-url',
  path: 'navigate',
  queryParameters: {'destination': coordinate.toString()},
);

Uri _geoUri(Coordinate coordinate, String? title) {
  final coordinateText = coordinate.toString();
  final titleText = title == null || title.isEmpty ? '' : '(${Uri.encodeComponent(title)})';
  return Uri.parse('geo:$coordinateText?q=$coordinateText$titleText');
}
