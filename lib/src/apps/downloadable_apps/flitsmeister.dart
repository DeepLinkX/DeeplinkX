import 'package:deeplink_x/src/src.dart';

/// Flitsmeister experimental map actions. Verify the installed edition before use.
class Flitsmeister extends App implements DownloadableApp, CatalogProvider {
  /// Open Flitsmeister.
  Flitsmeister.open();
  @override
  String get providerId => 'flitsmeister';
  @override
  String get androidPackageName => 'nl.flitsmeister';
  @override
  String? get macosBundleIdentifier => null;
  @override
  Uri get website => Uri.parse('https://www.flitsmeister.nl');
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
  static FlitsmeisterViewAction view({required Coordinate coordinate}) => FlitsmeisterViewAction._(_valid(coordinate));

  /// Directions with coordinates.
  static FlitsmeisterDirectionsWithCoordsAction directionsWithCoords({required Coordinate destination}) =>
      FlitsmeisterDirectionsWithCoordsAction._(_valid(destination));
}

/// Flitsmeister view request.
final class FlitsmeisterViewAction extends Flitsmeister implements IntentAppLinkAction, MapViewAction {
  FlitsmeisterViewAction._(this.coordinate) : super.open();
  @override
  final Coordinate coordinate;

  @override
  Uri get appLink => Uri.parse('geo:$coordinate?q=$coordinate');
  @override
  AndroidIntentOption get androidIntentOptions =>
      AndroidIntentOption(action: 'android.intent.action.VIEW', data: appLink.toString(), package: androidPackageName);
}

/// Flitsmeister directionsWithCoords request.
final class FlitsmeisterDirectionsWithCoordsAction extends Flitsmeister
    implements IntentAppLinkAction, MapDirectionsWithCoordsAction {
  FlitsmeisterDirectionsWithCoordsAction._(this.destination) : super.open();
  @override
  final Coordinate destination;

  @override
  Uri get appLink => Uri.parse('google.navigation:q=$destination');
  @override
  AndroidIntentOption get androidIntentOptions =>
      AndroidIntentOption(action: 'android.intent.action.VIEW', data: appLink.toString(), package: androidPackageName);
}
