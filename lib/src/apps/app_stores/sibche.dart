import 'package:deeplink_x/src/core/core.dart';

/// Sibche destination. Uses the target platform’s registered handler.
final class Sibche extends ProviderDestination implements Fallbackable, StoreOpenAppPageAction {
  Sibche._(Uri link) : super('sibche', link, {PlatformType.ios: link});

  /// Builds the app page destination for Sibche.
  factory Sibche.openAppPage({required String appId}) {
    if (!RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(appId)) {
      throw ArgumentError('Invalid Sibche destination.');
    }
    return Sibche._(Uri.parse('https://sibche.com/applications/$appId'));
  }

  /// Opens the store independently of any content destination.
  static StoreHome open() => StoreHome('sibche');

  @override
  Uri get fallbackLink => website;
  @override
  PlatformType get platform => PlatformType.ios;
}
