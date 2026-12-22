import 'package:deeplink_x/src/src.dart';

/// Organic Maps experimental map actions. Verify the installed edition before use.
class OrganicMaps extends App implements DownloadableApp, CatalogProvider {
  /// Open Organic Maps.
  OrganicMaps.open();
  @override
  String get providerId => 'organic_maps';
  @override
  String get androidPackageName => 'app.organicmaps';
  @override
  String? get macosBundleIdentifier => null;
  @override
  Uri get website => Uri.parse('https://organicmaps.app');
  @override
  List<PlatformType> get supportedPlatforms => [PlatformType.android, PlatformType.ios];
  @override
  List<StoreOpenAppPageAction> get storeActions => [
    PlayStore.openAppPage(packageName: androidPackageName),
    IOSAppStore.openAppPage(appId: '1567437057', appName: 'organic-maps'),
  ];
  @override
  String get customScheme => 'om';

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
  static OrganicMapsViewAction view({required Coordinate coordinate, String? label}) =>
      OrganicMapsViewAction._(_valid(coordinate), label);

  /// Directions with coordinates.
  static OrganicMapsDirectionsWithCoordsAction directionsWithCoords({
    required Coordinate destination,
    required Coordinate origin,
  }) => OrganicMapsDirectionsWithCoordsAction._(_valid(destination), _valid(origin));

  /// Search.
  static OrganicMapsSearchAction search({required String query}) {
    if (query.trim().isEmpty) {
      throw ArgumentError('Empty search.');
    }
    return OrganicMapsSearchAction._(query);
  }
}

/// Organic Maps view request.
final class OrganicMapsViewAction extends OrganicMaps implements IntentAppLinkAction, MapViewAction, Fallbackable {
  OrganicMapsViewAction._(this.coordinate, this.label) : super.open();
  @override
  final Coordinate coordinate;

  /// Optional marker label.
  final String? label;

  @override
  Uri get appLink =>
      Uri(scheme: 'om', host: 'map', queryParameters: {'v': '1', 'll': coordinate.toString(), 'n': ?label});
  @override
  AndroidIntentOption get androidIntentOptions =>
      AndroidIntentOption(action: 'android.intent.action.VIEW', data: appLink.toString(), package: androidPackageName);
  @override
  Uri get fallbackLink => Uri.https('omaps.app', '/map', appLink.queryParameters);
}

/// Organic Maps directionsWithCoords request.
final class OrganicMapsDirectionsWithCoordsAction extends OrganicMaps
    implements IntentAppLinkAction, MapDirectionsWithCoordsAction, Fallbackable {
  OrganicMapsDirectionsWithCoordsAction._(this.destination, this.origin) : super.open();
  @override
  final Coordinate destination;

  /// Starting point.
  final Coordinate origin;

  @override
  Uri get appLink => Uri(
    scheme: 'om',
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
  @override
  Uri get fallbackLink => Uri.https('omaps.app', '/route', appLink.queryParameters);
}

/// Organic Maps search request.
final class OrganicMapsSearchAction extends OrganicMaps implements IntentAppLinkAction, MapSearchAction, Fallbackable {
  OrganicMapsSearchAction._(this.query) : super.open();
  @override
  final String query;

  @override
  Uri get appLink => Uri(scheme: 'om', host: 'search', queryParameters: {'query': query});
  @override
  AndroidIntentOption get androidIntentOptions =>
      AndroidIntentOption(action: 'android.intent.action.VIEW', data: appLink.toString(), package: androidPackageName);
  @override
  Uri get fallbackLink => Uri.https('omaps.app', '/search', appLink.queryParameters);
}
