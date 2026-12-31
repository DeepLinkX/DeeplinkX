import 'package:deeplink_x/src/core/core.dart';

/// TransitJourney destination. Uses the target platform’s registered handler.
final class TransitJourney extends ProviderDestination implements Fallbackable {
  TransitJourney._(Uri link)
    : super('transit_journey', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.thetransitapp.droid');

  /// Builds the region destination for TransitJourney.
  factory TransitJourney.openRegion({required String region}) {
    if (!RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(region)) {
      throw ArgumentError('Invalid TransitJourney destination.');
    }
    return TransitJourney._(Uri.parse('https://transitapp.com/en/region/$region'));
  }

  @override
  Uri get fallbackLink => website;
}
