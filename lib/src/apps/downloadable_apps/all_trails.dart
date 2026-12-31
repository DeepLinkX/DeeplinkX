import 'package:deeplink_x/src/core/core.dart';

/// AllTrails destination. Uses the target platform’s registered handler.
final class AllTrails extends ProviderDestination implements Fallbackable {
  AllTrails._(Uri link)
    : super('all_trails', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.alltrails.alltrails');

  /// Builds the trail destination for AllTrails.
  factory AllTrails.openTrail({required String country, required String state, required String trail}) {
    if (!RegExp(r'^[a-z]{2}$').hasMatch(country) ||
        !RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(state) ||
        !RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(trail)) {
      throw ArgumentError('Invalid AllTrails destination.');
    }
    return AllTrails._(Uri.parse('https://www.alltrails.com/trail/$country/$state/$trail'));
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('all_trails', appleId: '405075943', playListing: true);

  @override
  Uri get fallbackLink => website;
}
