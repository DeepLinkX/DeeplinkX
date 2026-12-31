import 'package:deeplink_x/catalog.dart';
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

/// Whole-app launch target. Its website never contains destination inputs.
final class StoreHome implements StoreApp, CatalogProvider {
  /// Resolves identity and supported hosts from the public catalog.
  StoreHome(this.providerId) : _entry = providerCatalog[providerId]!;

  final ProviderSetup _entry;

  @override
  final String providerId;
  @override
  String? get androidPackageName => _entry.androidPackage;
  @override
  String? get customScheme => _entry.customScheme;
  @override
  String? get macosBundleIdentifier => _entry.macosBundleIdentifier;
  @override
  Uri get website => Uri.parse(_entry.website);
  @override
  List<PlatformType> get supportedPlatforms => _entry.platforms.map(PlatformType.values.byName).toList(growable: false);
  @override
  PlatformType get platform => supportedPlatforms.first;
}
