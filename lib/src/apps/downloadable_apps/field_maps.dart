import 'package:deeplink_x/src/core/core.dart';

/// FieldMaps destination. Uses the target platform’s registered handler.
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

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('field_maps', appleId: '1515671684', playListing: true);

  @override
  Uri get fallbackLink => website;
}
