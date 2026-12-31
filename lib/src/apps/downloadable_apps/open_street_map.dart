import 'package:deeplink_x/src/src.dart';

/// OpenStreetMap browser previews. No installed map is assumed.
final class OpenStreetMap {
  /// Creates a browser URL builder.
  const OpenStreetMap();

  /// Display a pin and the surrounding map.
  Uri marker({required Coordinate coordinate, int zoom = 15}) {
    if (zoom < 0 ||
        zoom > 19 ||
        !coordinate.latitude.isFinite ||
        !coordinate.longitude.isFinite ||
        coordinate.latitude.abs() > 90 ||
        coordinate.longitude.abs() > 180) {
      throw ArgumentError('Invalid viewport.');
    }
    return Uri.https('www.openstreetmap.org', '/', {
      'mlat': coordinate.latitude.toString(),
      'mlon': coordinate.longitude.toString(),
    }).replace(fragment: 'map=$zoom/${coordinate.latitude}/${coordinate.longitude}');
  }

  /// View a node, way or relation.
  Uri object({required String type, required int id}) {
    if (!const {'node', 'way', 'relation'}.contains(type) || id <= 0) {
      throw ArgumentError('Expected an OSM object.');
    }
    return Uri.https('www.openstreetmap.org', '/$type/$id');
  }

  /// Preview endpoints without launching guidance.
  Uri directionsWithCoords({required Coordinate origin, required Coordinate destination}) {
    marker(coordinate: origin);
    marker(coordinate: destination);
    return Uri.https('www.openstreetmap.org', '/directions', {'route': '$origin;$destination'});
  }
}
