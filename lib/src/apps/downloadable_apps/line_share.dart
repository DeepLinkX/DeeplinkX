import 'package:deeplink_x/src/core/core.dart';

/// LineShare destination. Confirm the installed edition handles the link.
final class LineShare extends ProviderDestination implements Fallbackable {
  LineShare._(Uri link)
    : super('line_share', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'jp.naver.line.android');

  /// Opens the text composer without choosing a recipient.
  factory LineShare.shareText({required String text}) {
    if (text.trim().isEmpty) {
      throw ArgumentError('Empty text.');
    }
    return LineShare._(Uri.parse('https://line.me/R/share?text=${Uri.encodeComponent(text)}'));
  }

  @override
  Uri get fallbackLink => website;
}
