import 'package:deeplink_x/src/core/core.dart';
import 'package:deeplink_x/src/core/current_app_listing.dart';

/// Delegates the listing to Android's default market or handler picker.
final class AndroidMarket implements StoreOpenAppPageAction {
  /// Creates an untargeted market request for [packageName].
  AndroidMarket.openAppPage({required this.packageName}) {
    if (!RegExp(r'^[A-Za-z][A-Za-z0-9_]*(\.[A-Za-z][A-Za-z0-9_]*)+$').hasMatch(packageName)) {
      throw ArgumentError('Expected an Android application ID');
    }
  }

  /// Application whose listing should be opened.
  final String packageName;

  /// Market destination, with no handler package set.
  AndroidIntentOption get intent => AndroidIntentOption(
    action: 'android.intent.action.VIEW',
    data: Uri(scheme: 'market', host: 'details', queryParameters: {'id': packageName}).toString(),
  );

  @override
  String? get androidPackageName => null;
  @override
  String? get customScheme => 'market';
  @override
  String? get macosBundleIdentifier => null;
  @override
  PlatformType get platform => PlatformType.android;
  @override
  List<PlatformType> get supportedPlatforms => const [PlatformType.android];
  @override
  Uri get website => Uri.parse('https://www.android.com/');

  /// Builds a listing for the Android application running this plugin.
  static StoreOpenAppPageAction openCurrentAppPage() => CurrentAppListing(
    null,
    (id) => AndroidMarket.openAppPage(
      packageName: id,
    ),
  );
}
