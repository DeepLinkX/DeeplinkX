import 'package:deeplink_x/src/core/core.dart';
import 'package:deeplink_x/src/utils/android_application_id.dart';

/// RuStore destination. Uses the target platform’s registered handler.
final class RuStore extends ProviderDestination implements Fallbackable, StoreOpenAppPageAction {
  RuStore._(Uri link) : super('ru_store', link, {PlatformType.android: link}, androidPackageName: 'ru.vk.store');

  /// Build a destination for a validated identifier.
  factory RuStore.openAppPage({required String packageName}) {
    if (!isAndroidApplicationId(packageName)) {
      throw ArgumentError('Invalid packageName.');
    }
    return RuStore._(Uri.parse('https://www.rustore.ru/catalog/app/$packageName'));
  }

  /// Opens the store independently of any content destination.
  static StoreHome open() => StoreHome('ru_store');

  @override
  Uri get fallbackLink => website;
  @override
  PlatformType get platform => PlatformType.android;
}
