import 'package:deeplink_x/src/core/core.dart';
import 'package:deeplink_x/src/utils/android_application_id.dart';

/// GalaxyStore destination. Uses the target platform’s registered handler.
final class GalaxyStore extends ProviderDestination implements Fallbackable, StoreOpenAppPageAction {
  GalaxyStore._(Uri link)
    : super('galaxy_store', link, {
        PlatformType.android: Uri.parse('samsungapps://ProductDetail/${link.pathSegments.last}'),
      }, androidPackageName: 'com.sec.android.app.samsungapps');

  /// Build a destination for a validated identifier.
  factory GalaxyStore.openAppPage({required String packageName}) {
    if (!isAndroidApplicationId(packageName)) {
      throw ArgumentError('Invalid packageName.');
    }
    return GalaxyStore._(Uri.parse('https://galaxystore.samsung.com/detail/$packageName'));
  }

  /// Opens Samsung's rating screen without submitting a review.
  static GalaxyReview rateApp({required String packageName}) =>
      GalaxyReview._(GalaxyStore.openAppPage(packageName: packageName).website);

  /// Opens the store independently of any content destination.
  static StoreHome open() => StoreHome('galaxy_store');

  @override
  Uri get fallbackLink => website;
  @override
  PlatformType get platform => PlatformType.android;
}

/// A rating destination has no automatic listing fallback.
final class GalaxyReview extends ProviderDestination {
  GalaxyReview._(Uri listing)
    : super('galaxy_store', listing, {
        PlatformType.android: Uri.parse('samsungapps://AppRating/${listing.pathSegments.last}'),
      }, androidPackageName: 'com.sec.android.app.samsungapps');
}
