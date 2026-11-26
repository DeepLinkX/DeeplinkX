import 'package:deeplink_x/src/src.dart';

/// TMAP navigation app (iOS and Android).
///
/// iOS query scheme in `LSApplicationQueriesSchemes`: `tmap`.
/// Android visibility query: `<package android:name="com.skt.tmap.ku" />`.
///
/// ```dart
/// await DeeplinkX().launchApp(TMap.open());
/// ```
///
/// [Provider guide](https://p-hatan.com/deeplink-x/apps/tmap/).
class TMap extends App implements DownloadableApp, CatalogProvider {
  /// Creates a new [TMap] instance.
  TMap();

  /// Creates an action to open TMAP (use with `launchApp`).
  factory TMap.open() => TMap();

  @override
  String get providerId => 'tmap';

  /// Store actions for TMAP.
  @override
  List<StoreOpenAppPageAction> get storeActions => [
    PlayStore.openAppPage(packageName: 'com.skt.tmap.ku'),
    IOSAppStore.openAppPage(appId: '431589174', appName: 'tmap'),
  ];

  /// Android package name.
  @override
  String get androidPackageName => 'com.skt.tmap.ku';

  /// Custom scheme for install detection and deeplinks.
  @override
  String get customScheme => 'tmap';

  /// macOS is not supported.
  @override
  String? get macosBundleIdentifier => null;

  /// Supported platforms (iOS and Android).
  @override
  List<PlatformType> get supportedPlatforms => [PlatformType.ios, PlatformType.android];

  /// TMAP web fallback.
  @override
  Uri get website => Uri.parse('https://www.tmap.co.kr/');

  /// Creates an action that shows [coordinate] on TMAP.
  static TMapViewAction view({
    required Coordinate coordinate,
    String? title,
  }) => TMapViewAction(
    coordinate: coordinate,
    title: title,
  );

  /// Creates an action that starts directions to [destination].
  static TMapDirectionsWithCoordsAction directionsWithCoords({
    required Coordinate destination,
    Coordinate? origin,
    String? destinationTitle,
    String? originTitle,
  }) => TMapDirectionsWithCoordsAction(
    destination: destination,
    origin: origin,
    destinationTitle: destinationTitle,
    originTitle: originTitle,
  );
}

/// TMAP show coordinate action.
class TMapViewAction extends TMap implements IntentAppLinkAction, AppLinkAppAction, Fallbackable, MapViewAction {
  /// Creates a new [TMapViewAction].
  TMapViewAction({
    required this.coordinate,
    required this.title,
  });

  /// Coordinate to show on the map.
  @override
  final Coordinate coordinate;

  /// Optional label for the coordinate.
  final String? title;

  @override
  Uri get appLink => Uri(
    scheme: 'tmap',
    host: 'viewmap',
    queryParameters: {
      if (title != null) 'name': title,
      'x': coordinate.longitude.toString(),
      'y': coordinate.latitude.toString(),
    },
  );

  @override
  AndroidIntentOption get androidIntentOptions => AndroidIntentOption(
    action: 'action_view',
    data: appLink.toString(),
    package: androidPackageName,
    flags: const [0x10000000],
  );

  @override
  Uri get fallbackLink => website;
}

/// TMAP coordinate directions action.
class TMapDirectionsWithCoordsAction extends TMap
    implements IntentAppLinkAction, AppLinkAppAction, Fallbackable, MapDirectionsWithCoordsAction {
  /// Creates a new [TMapDirectionsWithCoordsAction].
  TMapDirectionsWithCoordsAction({
    required this.destination,
    required this.origin,
    required this.destinationTitle,
    required this.originTitle,
  });

  /// Destination coordinate.
  @override
  final Coordinate destination;

  /// Optional origin coordinate.
  final Coordinate? origin;

  /// Optional destination label.
  final String? destinationTitle;

  /// Optional origin label.
  final String? originTitle;

  @override
  Uri get appLink {
    final routeOrigin = origin;
    final routeOriginTitle = originTitle;
    final routeDestinationTitle = destinationTitle;

    return Uri(
      scheme: 'tmap',
      host: 'route',
      queryParameters: {
        if (routeOrigin != null) ...{
          if (routeOriginTitle != null) 'startname': routeOriginTitle,
          'startx': routeOrigin.longitude.toString(),
          'starty': routeOrigin.latitude.toString(),
        },
        if (routeDestinationTitle != null) 'goalname': routeDestinationTitle,
        'goaly': destination.latitude.toString(),
        'goalx': destination.longitude.toString(),
        'carType': '1',
      },
    );
  }

  @override
  AndroidIntentOption get androidIntentOptions => AndroidIntentOption(
    action: 'action_view',
    data: appLink.toString(),
    package: androidPackageName,
    flags: const [0x10000000],
  );

  @override
  Uri get fallbackLink => website;
}
