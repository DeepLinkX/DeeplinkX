import 'package:deeplink_x/src/core/core.dart';

/// Komoot destination. Uses the target platform’s registered handler.
final class Komoot extends ProviderDestination implements Fallbackable {
  Komoot._(Uri link)
    : super('komoot', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'de.komoot.android');

  /// Builds the tour destination for Komoot.
  factory Komoot.openTour({required String tourId}) {
    if (!RegExp(r'^[1-9][0-9]*$').hasMatch(tourId)) {
      throw ArgumentError('Invalid Komoot destination.');
    }
    return Komoot._(Uri.parse('https://www.komoot.com/tour/$tourId'));
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('komoot', appleId: '447374873', playListing: true);

  @override
  Uri get fallbackLink => website;
}
