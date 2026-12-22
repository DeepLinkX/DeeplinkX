import 'package:deeplink_x/src/src.dart';

/// Balad experimental map actions. Verify the installed edition before use.
class Balad extends App implements DownloadableApp, CatalogProvider {
  /// Open Balad.
  Balad.open();
  @override
  String get providerId => 'balad';
  @override
  String get androidPackageName => 'com.baladmaps';
  @override
  String? get macosBundleIdentifier => null;
  @override
  Uri get website => Uri.parse('https://balad.ir');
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
  static BaladViewAction view({required Coordinate coordinate}) => BaladViewAction._(_valid(coordinate));

  /// Directions with coordinates.
  static BaladDirectionsWithCoordsAction directionsWithCoords({required Coordinate destination}) =>
      BaladDirectionsWithCoordsAction._(_valid(destination));

  /// Search.
  static BaladSearchAction search({required String query}) {
    if (query.trim().isEmpty) {
      throw ArgumentError('Empty search.');
    }
    return BaladSearchAction._(query);
  }
}

/// Balad view request.
final class BaladViewAction extends Balad implements IntentAppLinkAction, MapViewAction {
  BaladViewAction._(this.coordinate) : super.open();
  @override
  final Coordinate coordinate;

  @override
  Uri get appLink => Uri.parse('geo:$coordinate?q=$coordinate');
  @override
  AndroidIntentOption get androidIntentOptions =>
      AndroidIntentOption(action: 'android.intent.action.VIEW', data: appLink.toString(), package: androidPackageName);
}

/// Balad directionsWithCoords request.
final class BaladDirectionsWithCoordsAction extends Balad
    implements IntentAppLinkAction, MapDirectionsWithCoordsAction {
  BaladDirectionsWithCoordsAction._(this.destination) : super.open();
  @override
  final Coordinate destination;

  @override
  Uri get appLink => Uri.parse('google.navigation:q=$destination');
  @override
  AndroidIntentOption get androidIntentOptions =>
      AndroidIntentOption(action: 'android.intent.action.VIEW', data: appLink.toString(), package: androidPackageName);
}

/// Balad search request.
final class BaladSearchAction extends Balad implements IntentAppLinkAction, MapSearchAction {
  BaladSearchAction._(this.query) : super.open();
  @override
  final String query;

  @override
  Uri get appLink => Uri(scheme: 'geo', path: '0,0', queryParameters: {'q': query});
  @override
  AndroidIntentOption get androidIntentOptions =>
      AndroidIntentOption(action: 'android.intent.action.VIEW', data: appLink.toString(), package: androidPackageName);
}
