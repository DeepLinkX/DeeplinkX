import 'package:deeplink_x/src/core/core.dart';

/// OneStore destination. Confirm the installed edition handles the link.
final class OneStore extends ProviderDestination implements StoreOpenAppPageAction {
  OneStore._(Uri link) : super('one_store', link, {PlatformType.android: link});

  /// Build a destination for a validated identifier.
  factory OneStore.openAppPage({required String pid}) {
    if (!RegExp(r'^[0-9]+$').hasMatch(pid) || pid == '.' || pid == '..') {
      throw ArgumentError('Invalid pid.');
    }
    return OneStore._(Uri.parse('onestore://common/product/$pid'));
  }

  @override
  PlatformType get platform => PlatformType.android;
}
