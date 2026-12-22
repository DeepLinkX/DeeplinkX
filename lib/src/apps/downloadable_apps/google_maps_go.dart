import 'package:deeplink_x/src/src.dart';

/// Google Maps Go experimental map actions. Verify the installed edition before use.
class GoogleMapsGo extends App implements DownloadableApp, CatalogProvider {
  /// Open Google Maps Go.
  GoogleMapsGo.open();
  @override
  String get providerId => 'google_maps_go';
  @override
  String get androidPackageName => 'com.google.android.apps.mapslite';
  @override
  String? get macosBundleIdentifier => null;
  @override
  Uri get website => Uri.parse('https://maps.google.com');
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
  static GoogleMapsGoViewAction view({required Coordinate coordinate}) => GoogleMapsGoViewAction._(_valid(coordinate));

  /// Directions with coordinates.
  static GoogleMapsGoDirectionsWithCoordsAction directionsWithCoords({required Coordinate destination}) =>
      GoogleMapsGoDirectionsWithCoordsAction._(_valid(destination));

  /// Search.
  static GoogleMapsGoSearchAction search({required String query}) {
    if (query.trim().isEmpty) {
      throw ArgumentError('Empty search.');
    }
    return GoogleMapsGoSearchAction._(query);
  }
}

/// Google Maps Go view request.
final class GoogleMapsGoViewAction extends GoogleMapsGo implements IntentAppLinkAction, MapViewAction, Fallbackable {
  GoogleMapsGoViewAction._(this.coordinate) : super.open();
  @override
  final Coordinate coordinate;

  @override
  Uri get appLink => fallbackLink;
  @override
  AndroidIntentOption get androidIntentOptions =>
      AndroidIntentOption(action: 'android.intent.action.VIEW', data: appLink.toString(), package: androidPackageName);
  @override
  Uri get fallbackLink => Uri.https('www.google.com', '/maps/search/', {'api': '1', 'query': coordinate.toString()});
}

/// Google Maps Go directionsWithCoords request.
final class GoogleMapsGoDirectionsWithCoordsAction extends GoogleMapsGo
    implements IntentAppLinkAction, MapDirectionsWithCoordsAction, Fallbackable {
  GoogleMapsGoDirectionsWithCoordsAction._(this.destination) : super.open();
  @override
  final Coordinate destination;

  @override
  Uri get appLink => fallbackLink;
  @override
  AndroidIntentOption get androidIntentOptions =>
      AndroidIntentOption(action: 'android.intent.action.VIEW', data: appLink.toString(), package: androidPackageName);
  @override
  Uri get fallbackLink =>
      Uri.https('www.google.com', '/maps/dir/', {'api': '1', 'destination': destination.toString()});
}

/// Google Maps Go search request.
final class GoogleMapsGoSearchAction extends GoogleMapsGo
    implements IntentAppLinkAction, MapSearchAction, Fallbackable {
  GoogleMapsGoSearchAction._(this.query) : super.open();
  @override
  final String query;

  @override
  Uri get appLink => fallbackLink;
  @override
  AndroidIntentOption get androidIntentOptions =>
      AndroidIntentOption(action: 'android.intent.action.VIEW', data: appLink.toString(), package: androidPackageName);
  @override
  Uri get fallbackLink => Uri.https('www.google.com', '/maps/search/', {'api': '1', 'query': query});
}
