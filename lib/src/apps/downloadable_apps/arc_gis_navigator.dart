import 'package:deeplink_x/src/core/core.dart';

/// ArcGisNavigator destination. Uses the target platform’s registered handler.
final class ArcGisNavigator extends ProviderDestination implements Fallbackable {
  ArcGisNavigator._(Uri link)
    : super('arc_gis_navigator', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.esri.navigator');

  /// Plan stops without starting navigation.
  factory ArcGisNavigator.stops({required List<Coordinate> points, List<String>? names}) {
    if (points.isEmpty || names != null && (names.length != points.length || names.any((s) => s.trim().isEmpty))) {
      throw ArgumentError('Stops and labels must match.');
    }
    if (points.any(
      (p) => !p.latitude.isFinite || !p.longitude.isFinite || p.latitude.abs() > 90 || p.longitude.abs() > 180,
    )) {
      throw ArgumentError('Invalid coordinates.');
    }
    return ArcGisNavigator._(
      Uri.https('navigator.arcgis.app', '', {'stop': points.map((p) => p.toString()).toList(), 'stopname': ?names}),
    );
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('arc_gis_navigator', appleId: '980973560', playListing: true);

  @override
  Uri get fallbackLink => website;
}
