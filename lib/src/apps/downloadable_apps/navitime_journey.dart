import 'package:deeplink_x/src/core/core.dart';

/// NavitimeJourney destination. Uses the target platform’s registered handler.
final class NavitimeJourney extends ProviderDestination implements Fallbackable {
  NavitimeJourney._(Uri link)
    : super('navitime_journey', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.navitime.local.navitime');

  /// Builds the point destination for NavitimeJourney.
  factory NavitimeJourney.openPoint({required String nodeId}) {
    if (!RegExp(r'^[0-9]+$').hasMatch(nodeId)) {
      throw ArgumentError('Invalid NavitimeJourney destination.');
    }
    return NavitimeJourney._(Uri.parse('https://www.navitime.co.jp/poi?node=$nodeId'));
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('navitime_journey', appleId: '365876050', playListing: true);

  @override
  Uri get fallbackLink => website;
}
