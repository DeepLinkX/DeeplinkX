import 'package:deeplink_x/src/core/core.dart';

/// RuStore destination. Confirm the installed edition handles the link.
final class RuStore extends ProviderDestination implements Fallbackable, StoreOpenAppPageAction {
  RuStore._(Uri link) : super('ru_store', link, {PlatformType.android: link}, androidPackageName: 'ru.vk.store');

  /// Build a destination for a validated identifier.
  factory RuStore.openAppPage({required String packageName}) {
    if (!RegExp(r'^[A-Za-z][A-Za-z0-9_]*(?:[.][A-Za-z0-9_]+)+$').hasMatch(packageName) ||
        packageName == '.' ||
        packageName == '..') {
      throw ArgumentError('Invalid packageName.');
    }
    return RuStore._(Uri.parse('https://www.rustore.ru/catalog/app/$packageName'));
  }

  @override
  Uri get fallbackLink => website;
  @override
  PlatformType get platform => PlatformType.android;
}
