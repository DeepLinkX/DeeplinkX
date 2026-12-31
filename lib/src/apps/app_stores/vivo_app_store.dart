import 'package:deeplink_x/src/core/core.dart';
import 'package:deeplink_x/src/utils/android_application_id.dart';

/// VivoAppStore destination. Uses the target platform’s registered handler.
final class VivoAppStore extends ProviderDestination implements StoreOpenAppPageAction {
  VivoAppStore._(Uri link)
    : super('vivo_app_store', link, {PlatformType.android: link}, androidPackageName: 'com.bbk.appstore');

  /// Build a destination for a validated identifier.
  factory VivoAppStore.openAppPage({required String packageName}) {
    if (!isAndroidApplicationId(packageName)) {
      throw ArgumentError('Invalid packageName.');
    }
    return VivoAppStore._(Uri.parse('market://details?id=$packageName'));
  }

  /// Opens the store independently of any content destination.
  static StoreHome open() => StoreHome('vivo_app_store');

  @override
  PlatformType get platform => PlatformType.android;
}
