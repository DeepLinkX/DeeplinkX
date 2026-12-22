import 'package:deeplink_x/src/src.dart';

/// Magic Earth experimental map actions. Verify the installed edition before use.
class MagicEarth extends App implements DownloadableApp, CatalogProvider {
  /// Open Magic Earth.
  MagicEarth.open();
  @override
  String get providerId => 'magic_earth';
  @override
  String get androidPackageName => 'com.generalmagic.magicearth';
  @override
  String? get macosBundleIdentifier => null;
  @override
  Uri get website => Uri.parse('https://www.magicearth.com');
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
  static MagicEarthViewAction view({required Coordinate coordinate}) => MagicEarthViewAction._(_valid(coordinate));

  /// Directions with coordinates.
  static MagicEarthDirectionsWithCoordsAction directionsWithCoords({required Coordinate destination}) =>
      MagicEarthDirectionsWithCoordsAction._(_valid(destination));
}

/// Magic Earth view request.
final class MagicEarthViewAction extends MagicEarth implements IntentAppLinkAction, MapViewAction {
  MagicEarthViewAction._(this.coordinate) : super.open();
  @override
  final Coordinate coordinate;

  @override
  Uri get appLink => Uri.parse('geo:$coordinate?q=$coordinate');
  @override
  AndroidIntentOption get androidIntentOptions =>
      AndroidIntentOption(action: 'android.intent.action.VIEW', data: appLink.toString(), package: androidPackageName);
}

/// Magic Earth directionsWithCoords request.
final class MagicEarthDirectionsWithCoordsAction extends MagicEarth
    implements IntentAppLinkAction, MapDirectionsWithCoordsAction {
  MagicEarthDirectionsWithCoordsAction._(this.destination) : super.open();
  @override
  final Coordinate destination;

  @override
  Uri get appLink => Uri.parse('google.navigation:q=$destination');
  @override
  AndroidIntentOption get androidIntentOptions =>
      AndroidIntentOption(action: 'android.intent.action.VIEW', data: appLink.toString(), package: androidPackageName);
}
