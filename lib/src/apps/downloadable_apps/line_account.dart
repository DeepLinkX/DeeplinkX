import 'package:deeplink_x/src/core/core.dart';

/// Line destination. Uses the target platform’s registered handler.
final class Line extends ProviderDestination implements Fallbackable {
  Line._(Uri link)
    : super('line', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'jp.naver.line.android');

  /// Builds the account destination for Line.
  factory Line.openAccount({required String account}) {
    if (!RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(account)) {
      throw ArgumentError('Invalid Line destination.');
    }
    return Line._(Uri.parse('https://line.me/R/ti/p/@$account'));
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('line', appleId: '443904275', playListing: true);

  @override
  Uri get fallbackLink => website;

  /// Opens the text composer.
  static LineShare shareText({required String text}) => LineShare._shareText(text: text);
}

/// LineShare destination. Uses the target platform’s registered handler.
final class LineShare extends ProviderDestination implements Fallbackable, ShareAction {
  LineShare._(Uri link)
    : super('line', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'jp.naver.line.android');

  /// Opens the text composer without choosing a recipient.
  factory LineShare._shareText({required String text}) {
    if (text.trim().isEmpty) {
      throw ArgumentError('Empty text.');
    }
    return LineShare._(Uri.parse('https://line.me/R/share?text=${Uri.encodeComponent(text)}'));
  }

  @override
  Uri get fallbackLink => website;
}
