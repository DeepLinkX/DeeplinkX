import 'package:deeplink_x/src/core/core.dart';

/// FieldMaps destination. Confirm the installed edition handles the link.
final class FieldMaps extends ProviderDestination implements Fallbackable {
  FieldMaps._(Uri link)
    : super('field_maps', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.esri.fieldmaps');

  /// Open a map, optionally searching it.
  factory FieldMaps.openMap({required String itemId, String? search}) {
    if (!RegExp(r'^[a-fA-F0-9]{32}$').hasMatch(itemId) || search != null && search.trim().isEmpty) {
      throw ArgumentError('Expected a map ID and nonempty search if specified.');
    }
    return FieldMaps._(
      Uri.https('fieldmaps.arcgis.app', '/', {
        'referenceContext': search == null ? 'open' : 'search',
        'itemID': itemId,
        'search': ?search,
      }),
    );
  }

  @override
  Uri get fallbackLink => website;
}
