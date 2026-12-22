import 'package:deeplink_x/src/src.dart';

/// Petal Maps experimental map actions. Verify the installed edition before use.
class PetalMaps extends App implements DownloadableApp, CatalogProvider {
  /// Open Petal Maps.
  PetalMaps.open();
  @override
  String get providerId => 'petal_maps';
  @override
  String get androidPackageName => 'com.huawei.maps.app';
  @override
  String? get macosBundleIdentifier => null;
  @override
  Uri get website => Uri.parse('https://www.petalmaps.com');
  @override
  List<PlatformType> get supportedPlatforms => [PlatformType.android];
  @override
  List<StoreOpenAppPageAction> get storeActions => [
    PlayStore.openAppPage(packageName: androidPackageName),
  ];
  @override
  String? get customScheme => null;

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
  static PetalMapsViewAction view({required Coordinate coordinate}) => PetalMapsViewAction._(_valid(coordinate));

  /// Directions with coordinates.
  static PetalMapsDirectionsWithCoordsAction directionsWithCoords({
    required Coordinate destination,
    required Coordinate origin,
  }) => PetalMapsDirectionsWithCoordsAction._(_valid(destination), _valid(origin));

  /// Search.
  static PetalMapsSearchAction search({required String query}) {
    if (query.trim().isEmpty) {
      throw ArgumentError('Empty search.');
    }
    return PetalMapsSearchAction._(query);
  }
}

/// Petal Maps view request.
final class PetalMapsViewAction extends PetalMaps implements IntentAppLinkAction, MapViewAction {
  PetalMapsViewAction._(this.coordinate) : super.open();
  @override
  final Coordinate coordinate;

  @override
  Uri get appLink => Uri(
    scheme: 'petalmaps',
    host: 'poidetail',
    queryParameters: {'center': coordinate.toString(), 'marker': coordinate.toString(), 'z': '15'},
  );
  @override
  AndroidIntentOption get androidIntentOptions =>
      AndroidIntentOption(action: 'android.intent.action.VIEW', data: appLink.toString(), package: androidPackageName);
}

/// Petal Maps directionsWithCoords request.
final class PetalMapsDirectionsWithCoordsAction extends PetalMaps
    implements IntentAppLinkAction, MapDirectionsWithCoordsAction, Fallbackable {
  PetalMapsDirectionsWithCoordsAction._(this.destination, this.origin) : super.open();
  @override
  final Coordinate destination;

  /// Starting point.
  final Coordinate origin;

  @override
  Uri get appLink => Uri(scheme: 'petalmaps', host: 'route', queryParameters: fallbackLink.queryParameters);
  @override
  AndroidIntentOption get androidIntentOptions =>
      AndroidIntentOption(action: 'android.intent.action.VIEW', data: appLink.toString(), package: androidPackageName);
  @override
  Uri get fallbackLink => Uri.https('www.petalmaps.com', '/routes/', {
    'saddr': origin.toString(),
    'daddr': destination.toString(),
    'type': 'drive',
  });
}

/// Petal Maps search request.
final class PetalMapsSearchAction extends PetalMaps implements IntentAppLinkAction, MapSearchAction {
  PetalMapsSearchAction._(this.query) : super.open();
  @override
  final String query;

  @override
  Uri get appLink => Uri.parse('petalmaps://textSearch?text=${Uri.encodeComponent(query)}');
  @override
  AndroidIntentOption get androidIntentOptions =>
      AndroidIntentOption(action: 'android.intent.action.VIEW', data: appLink.toString(), package: androidPackageName);
}
