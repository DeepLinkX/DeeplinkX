import 'package:deeplink_x/src/core/core.dart';

/// Messenger destination. Uses the target platform’s registered handler.
final class Messenger extends ProviderDestination implements Fallbackable {
  Messenger._(Uri link)
    : super('messenger', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.facebook.orca');

  /// Builds the chat destination for Messenger.
  factory Messenger.openChat({required String username}) {
    if (!RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(username)) {
      throw ArgumentError('Invalid Messenger destination.');
    }
    return Messenger._(Uri.parse('https://m.me/$username'));
  }

  @override
  Uri get fallbackLink => website;
}
