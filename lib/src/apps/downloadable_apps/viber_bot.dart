import 'package:deeplink_x/src/core/core.dart';

/// ViberBot destination. Confirm the installed edition handles the link.
final class ViberBot extends ProviderDestination {
  ViberBot._(Uri link)
    : super('viber_bot', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.viber.voip');

  /// A bot URI may trigger a start event.
  factory ViberBot.openBot({required String id}) {
    if (!RegExp(r'^[a-zA-Z0-9_-]+$').hasMatch(id)) {
      throw ArgumentError('Invalid bot ID');
    }
    return ViberBot._(Uri.parse('viber://pa?chatURI=$id'));
  }
}
