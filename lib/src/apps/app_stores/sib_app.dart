import 'package:deeplink_x/src/core/core.dart';

/// SibApp destination. Uses the target platform’s registered handler.
final class SibApp extends ProviderDestination implements Fallbackable, StoreOpenAppPageAction {
  SibApp._(Uri link) : super('sib_app', link, {PlatformType.ios: link});

  /// Builds the app page destination for SibApp.
  factory SibApp.openAppPage({required String appId}) {
    if (!RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(appId)) {
      throw ArgumentError('Invalid SibApp destination.');
    }
    return SibApp._(Uri.parse('https://sibapp.com/applications/$appId'));
  }

  /// Opens the store independently of any content destination.
  static StoreHome open() => StoreHome('sib_app');

  @override
  Uri get fallbackLink => website;
  @override
  PlatformType get platform => PlatformType.ios;
}
