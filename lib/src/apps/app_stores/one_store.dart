import 'package:deeplink_x/src/core/core.dart';

/// OneStore destination. Uses the target platform’s registered handler.
final class OneStore extends ProviderDestination implements StoreOpenAppPageAction {
  OneStore._(Uri link) : super('one_store', link, {PlatformType.android: link});

  /// Build a destination for a validated identifier.
  factory OneStore.openAppPage({required String pid}) {
    if (!RegExp(r'^[0-9]+$').hasMatch(pid) || pid == '.' || pid == '..') {
      throw ArgumentError('Invalid pid.');
    }
    return OneStore._(Uri.parse('onestore://common/product/$pid'));
  }

  /// Opens the store independently of any content destination.
  static StoreHome open() => StoreHome('one_store');

  @override
  PlatformType get platform => PlatformType.android;
}
