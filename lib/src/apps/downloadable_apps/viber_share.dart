import 'package:deeplink_x/src/core/core.dart';

/// ViberShare destination. Confirm the installed edition handles the link.
final class ViberShare extends ProviderDestination {
  ViberShare._(Uri link)
    : super('viber_share', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.viber.voip');

  /// Opens the text composer without choosing a recipient.
  factory ViberShare.shareText({required String text}) {
    if (text.trim().isEmpty) {
      throw ArgumentError('Empty text.');
    }
    return ViberShare._(Uri.parse('viber://forward?text=${Uri.encodeComponent(text)}'));
  }
}
