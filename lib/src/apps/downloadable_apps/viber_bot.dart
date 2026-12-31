import 'package:deeplink_x/src/core/core.dart';

/// Viber destination. Uses the target platform’s registered handler.
final class Viber extends ProviderDestination {
  Viber._(Uri link)
    : super('viber', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.viber.voip');

  /// A bot URI may trigger a start event.
  factory Viber.openBot({required String id}) {
    if (!RegExp(r'^[a-zA-Z0-9_-]+$').hasMatch(id)) {
      throw ArgumentError('Invalid bot ID');
    }
    return Viber._(Uri.parse('viber://pa?chatURI=$id'));
  }

  /// Opens the text composer.
  static ViberShare shareText({required String text}) => ViberShare._shareText(text: text);

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('viber', appleId: '382617920', playListing: true);
}

/// ViberShare destination. Uses the target platform’s registered handler.
final class ViberShare extends ProviderDestination implements ShareAction {
  ViberShare._(Uri link)
    : super('viber', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.viber.voip');

  /// Opens the text composer without choosing a recipient.
  factory ViberShare._shareText({required String text}) {
    if (text.trim().isEmpty) {
      throw ArgumentError('Empty text.');
    }
    return ViberShare._(Uri.parse('viber://forward?text=${Uri.encodeComponent(text)}'));
  }
}
