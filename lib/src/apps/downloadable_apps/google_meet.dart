import 'package:deeplink_x/src/core/core.dart';

/// GoogleMeet destination. Uses the target platform’s registered handler.
final class GoogleMeet extends ProviderDestination implements Fallbackable {
  GoogleMeet._(Uri link)
    : super('google_meet', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.google.android.apps.tachyon');

  /// Builds the meeting destination for GoogleMeet.
  factory GoogleMeet.openMeeting({required String code}) {
    if (!RegExp(r'^[a-z]{3}-[a-z]{4}-[a-z]{3}$').hasMatch(code)) {
      throw ArgumentError('Invalid GoogleMeet destination.');
    }
    return GoogleMeet._(Uri.parse('https://meet.google.com/$code'));
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('google_meet', appleId: '1096918571', playListing: true);

  @override
  Uri get fallbackLink => website;
}
