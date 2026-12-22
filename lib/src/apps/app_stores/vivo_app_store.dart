import 'package:deeplink_x/src/core/core.dart';

/// VivoAppStore destination. Confirm the installed edition handles the link.
final class VivoAppStore extends ProviderDestination implements StoreOpenAppPageAction {
  VivoAppStore._(Uri link)
    : super('vivo_app_store', link, {PlatformType.android: link}, androidPackageName: 'com.bbk.appstore');

  /// Build a destination for a validated identifier.
  factory VivoAppStore.openAppPage({required String packageName}) {
    if (!RegExp(r'^[a-zA-Z][A-Za-z0-9_]*(?:[.][A-Za-z0-9_]+)+$').hasMatch(packageName) ||
        packageName == '.' ||
        packageName == '..') {
      throw ArgumentError('Invalid packageName.');
    }
    return VivoAppStore._(Uri.parse('market://details?id=$packageName'));
  }

  @override
  PlatformType get platform => PlatformType.android;
}
