import 'package:deeplink_x/src/src.dart';

/// MAPS.ME experimental map actions. Verify the installed edition before use.
class MapsMe extends App implements DownloadableApp, CatalogProvider {
  /// Open MAPS.ME.
  MapsMe.open();
  @override
  String get providerId => 'maps_me';
  @override
  String get androidPackageName => 'com.mapswithme.maps.pro';
  @override
  String? get macosBundleIdentifier => null;
  @override
  Uri get website => Uri.parse('https://maps.me');
  @override
  List<PlatformType> get supportedPlatforms => [PlatformType.android, PlatformType.ios];
  @override
  List<StoreOpenAppPageAction> get storeActions => [
    PlayStore.openAppPage(packageName: androidPackageName),
    IOSAppStore.openAppPage(appId: '510623322', appName: 'maps-me'),
  ];
  @override
  String get customScheme => 'mapsme';

  static Coordinate _valid(Coordinate point) {
    if (!point.latitude.isFinite ||
        !point.longitude.isFinite ||
        point.latitude.abs() > 90 ||
        point.longitude.abs() > 180) {
      throw ArgumentError('Invalid map coordinate.');
    }
    return point;
  }

  /// View map.
  static MapsMeViewAction view({required Coordinate coordinate, String? label}) =>
      MapsMeViewAction._(_valid(coordinate), label);

  /// Directions with coordinates.
  static MapsMeDirectionsWithCoordsAction directionsWithCoords({
    required Coordinate destination,
    required Coordinate origin,
  }) => MapsMeDirectionsWithCoordsAction._(_valid(destination), _valid(origin));
}

/// MAPS.ME view request.
final class MapsMeViewAction extends MapsMe implements IntentAppLinkAction, MapViewAction {
  MapsMeViewAction._(this.coordinate, this.label) : super.open();
  @override
  final Coordinate coordinate;

  /// Optional marker label.
  final String? label;

  @override
  Uri get appLink =>
      Uri(scheme: 'mapsme', host: 'map', queryParameters: {'v': '1', 'll': coordinate.toString(), 'n': ?label});
  @override
  AndroidIntentOption get androidIntentOptions =>
      AndroidIntentOption(action: 'android.intent.action.VIEW', data: appLink.toString(), package: androidPackageName);
}

/// MAPS.ME directionsWithCoords request.
final class MapsMeDirectionsWithCoordsAction extends MapsMe
    implements IntentAppLinkAction, MapDirectionsWithCoordsAction {
  MapsMeDirectionsWithCoordsAction._(this.destination, this.origin) : super.open();
  @override
  final Coordinate destination;

  /// Starting point.
  final Coordinate origin;

  @override
  Uri get appLink => Uri(
    scheme: 'mapsme',
    host: 'route',
    queryParameters: {
      'sll': origin.toString(),
      'saddr': 'Start',
      'dll': destination.toString(),
      'daddr': 'End',
      'type': 'vehicle',
    },
  );
  @override
  AndroidIntentOption get androidIntentOptions =>
      AndroidIntentOption(action: 'android.intent.action.VIEW', data: appLink.toString(), package: androidPackageName);
}
