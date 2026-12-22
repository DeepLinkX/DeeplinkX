import 'package:deeplink_x/src/core/core.dart';

/// GalaxyStore destination. Confirm the installed edition handles the link.
final class GalaxyStore extends ProviderDestination implements Fallbackable, StoreOpenAppPageAction {
  GalaxyStore._(Uri link)
    : super('galaxy_store', link, {
        PlatformType.android: Uri.parse('samsungapps://ProductDetail/${link.pathSegments.last}'),
      }, androidPackageName: 'com.sec.android.app.samsungapps');

  /// Build a destination for a validated identifier.
  factory GalaxyStore.openAppPage({required String packageName}) {
    if (!RegExp(r'^[A-Za-z][A-Za-z0-9_]*(?:[.][A-Za-z0-9_]+)+$').hasMatch(packageName) ||
        packageName == '.' ||
        packageName == '..') {
      throw ArgumentError('Invalid packageName.');
    }
    return GalaxyStore._(Uri.parse('https://galaxystore.samsung.com/detail/$packageName'));
  }

  /// Opens Samsung's rating screen without submitting a review.
  static GalaxyReview rateApp({required String packageName}) =>
      GalaxyReview._(GalaxyStore.openAppPage(packageName: packageName).website);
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
