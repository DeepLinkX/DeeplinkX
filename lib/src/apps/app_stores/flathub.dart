import 'package:deeplink_x/src/core/core.dart';

/// Flathub destination. Confirm the installed edition handles the link.
final class Flathub extends ProviderDestination implements Fallbackable, StoreOpenAppPageAction {
  Flathub._(Uri link) : super('flathub', link, {PlatformType.linux: Uri.parse('appstream:${link.pathSegments.last}')});

  /// Build a destination for a validated identifier.
  factory Flathub.openAppPage({required String appId}) {
    if (!RegExp(r'^[A-Za-z][A-Za-z0-9_]*(?:[.][A-Za-z0-9_]+)+$').hasMatch(appId) || appId == '.' || appId == '..') {
      throw ArgumentError('Invalid appId.');
    }
    return Flathub._(Uri.parse('https://flathub.org/apps/$appId'));
  }

  @override
  Uri get fallbackLink => website;
  @override
  PlatformType get platform => PlatformType.linux;
}
