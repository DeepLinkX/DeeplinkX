import 'package:deeplink_x/src/core/core.dart';

/// A provider destination with an explicit native target per host.
///
/// An associated link can open without exposing installation status.
/// On iOS the OS must accept the association without opening a browser.
abstract base class ProviderDestination implements AppAction, CatalogProvider {
  /// Defines the native routes for a single immutable destination.
  ProviderDestination(this.providerId, this.website, Map<PlatformType, Uri> routes, {this.androidPackageName})
    : nativeLinks = Map.unmodifiable(routes);

  @override
  final String providerId;
  @override
  final Uri website;
  @override
  final String? androidPackageName;

  /// Native handoffs, independent of browser policy.
  final Map<PlatformType, Uri> nativeLinks;

  @override
  List<PlatformType> get supportedPlatforms => nativeLinks.keys.toList(growable: false);
  @override
  String? get macosBundleIdentifier => null;
  @override
  String? get customScheme => null;
}
