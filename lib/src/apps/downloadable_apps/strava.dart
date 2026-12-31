import 'package:deeplink_x/src/core/core.dart';

/// Strava destination. Uses the target platform’s registered handler.
final class Strava extends ProviderDestination implements Fallbackable {
  Strava._(Uri link)
    : super('strava', link, {PlatformType.android: link, PlatformType.ios: link}, androidPackageName: 'com.strava');

  /// Builds the route destination for Strava.
  factory Strava.openRoute({required String routeId}) {
    if (!RegExp(r'^[1-9][0-9]*$').hasMatch(routeId)) {
      throw ArgumentError('Invalid Strava destination.');
    }
    return Strava._(Uri.parse('https://www.strava.com/routes/$routeId'));
  }

  /// Builds the activity destination for Strava.
  factory Strava.openActivity({required String activityId}) {
    if (!RegExp(r'^[1-9][0-9]*$').hasMatch(activityId)) {
      throw ArgumentError('Invalid Strava destination.');
    }
    return Strava._(Uri.parse('https://www.strava.com/activities/$activityId'));
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('strava', appleId: '426826309', playListing: true);

  @override
  Uri get fallbackLink => website;
}
