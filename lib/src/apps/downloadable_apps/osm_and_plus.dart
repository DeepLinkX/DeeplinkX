import 'package:deeplink_x/src/src.dart';

/// OsmAnd+ experimental map actions. Verify the installed edition before use.
class OsmAndPlus extends App implements DownloadableApp, CatalogProvider {
  /// Open OsmAnd+.
  OsmAndPlus.open();
  @override
  String get providerId => 'osm_and_plus';
  @override
  String get androidPackageName => 'net.osmand.plus';
  @override
  String? get macosBundleIdentifier => null;
  @override
  Uri get website => Uri.parse('https://osmand.net');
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
  static OsmAndPlusViewAction view({required Coordinate coordinate}) => OsmAndPlusViewAction._(_valid(coordinate));

  /// Directions with coordinates.
  static OsmAndPlusDirectionsWithCoordsAction directionsWithCoords({required Coordinate destination}) =>
      OsmAndPlusDirectionsWithCoordsAction._(_valid(destination));
}

/// OsmAnd+ view request.
final class OsmAndPlusViewAction extends OsmAndPlus implements IntentAppLinkAction, MapViewAction, Fallbackable {
  OsmAndPlusViewAction._(this.coordinate) : super.open();
  @override
  final Coordinate coordinate;

  @override
  Uri get appLink => Uri.https('osmand.net', '/go', {
    'lat': coordinate.latitude.toString(),
    'lon': coordinate.longitude.toString(),
    'z': '15',
  });
  @override
  AndroidIntentOption get androidIntentOptions =>
      AndroidIntentOption(action: 'android.intent.action.VIEW', data: appLink.toString(), package: androidPackageName);
  @override
  Uri get fallbackLink => Uri.https('osmand.net', '/map/', {'pin': coordinate.toString()});
}

/// OsmAnd+ directionsWithCoords request.
final class OsmAndPlusDirectionsWithCoordsAction extends OsmAndPlus
    implements IntentAppLinkAction, MapDirectionsWithCoordsAction, Fallbackable {
  OsmAndPlusDirectionsWithCoordsAction._(this.destination) : super.open();
  @override
  final Coordinate destination;

  @override
  Uri get appLink => Uri.parse('osmand.navigation:q=$destination');
  @override
  AndroidIntentOption get androidIntentOptions =>
      AndroidIntentOption(action: 'android.intent.action.VIEW', data: appLink.toString(), package: androidPackageName);
  @override
  Uri get fallbackLink => Uri.https('osmand.net', '/map/', {'finish': destination.toString()});
}
