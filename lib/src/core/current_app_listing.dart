import 'package:deeplink_x/src/core/core.dart';

/// Defers the Android listing until the host application ID is available.
final class CurrentAppListing implements StoreOpenAppPageAction, CatalogProvider {
  /// With no explicit store, the operating system chooses the handler.
  const CurrentAppListing(this.store, this.resolve);

  /// Target store, or null for the system market.
  final StoreApp? store;

  /// Creates the explicit listing for this application ID.
  final StoreOpenAppPageAction Function(String) resolve;

  @override
  String get providerId => (store as CatalogProvider?)?.providerId ?? 'android_market';
  @override
  PlatformType get platform => PlatformType.android;
  @override
  List<PlatformType> get supportedPlatforms => const [PlatformType.android];
  @override
  String? get androidPackageName => store?.androidPackageName;
  @override
  String? get customScheme => store?.customScheme ?? 'market';
  @override
  String? get macosBundleIdentifier => null;
  @override
  Uri get website => store?.website ?? Uri.https('www.android.com');
}
