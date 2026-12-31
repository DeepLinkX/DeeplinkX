import 'package:deeplink_x/src/core/core.dart';

/// Anardoni destination. Uses the target platform’s registered handler.
final class Anardoni extends ProviderDestination implements Fallbackable, StoreOpenAppPageAction {
  Anardoni._(Uri link) : super('anardoni', link, {PlatformType.ios: link});

  /// Builds the app page destination for Anardoni.
  factory Anardoni.openAppPage({required String appId}) {
    if (!RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(appId)) {
      throw ArgumentError('Invalid Anardoni destination.');
    }
    return Anardoni._(Uri.parse('https://anardoni.com/ios/app/$appId'));
  }

  /// Opens the store independently of any content destination.
  static StoreHome open() => StoreHome('anardoni');

  @override
  Uri get fallbackLink => website;
  @override
  PlatformType get platform => PlatformType.ios;
}
