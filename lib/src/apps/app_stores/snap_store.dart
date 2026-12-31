import 'package:deeplink_x/src/core/core.dart';

/// SnapStore destination. Uses the target platform’s registered handler.
final class SnapStore extends ProviderDestination implements Fallbackable, StoreOpenAppPageAction {
  SnapStore._(Uri link)
    : super('snap_store', link, {PlatformType.linux: Uri.parse('snap://${link.pathSegments.last}')});

  /// Build a destination for a validated identifier.
  factory SnapStore.openAppPage({required String snap}) {
    if (!RegExp(r'^[a-z0-9]+(?:-[a-z0-9]+)*$').hasMatch(snap) || snap == '.' || snap == '..') {
      throw ArgumentError('Invalid snap.');
    }
    return SnapStore._(Uri.parse('https://snapcraft.io/$snap'));
  }

  /// Opens the store independently of any content destination.
  static StoreHome open() => StoreHome('snap_store');

  @override
  Uri get fallbackLink => website;
  @override
  PlatformType get platform => PlatformType.linux;
}
