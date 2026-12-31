import 'package:deeplink_x/src/core/core.dart';

/// Lemon8 destination. Uses the target platform’s registered handler.
final class Lemon8 extends ProviderDestination implements Fallbackable {
  Lemon8._(Uri link)
    : super('lemon8', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.bd.nproject');

  /// Builds the article destination for Lemon8.
  factory Lemon8.openArticle({required String username, required String articleId}) {
    if (!RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(username) || !RegExp(r'^[1-9][0-9]*$').hasMatch(articleId)) {
      throw ArgumentError('Invalid Lemon8 destination.');
    }
    return Lemon8._(Uri.parse('https://www.lemon8-app.com/@$username/$articleId'));
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('lemon8', appleId: '1498607143', playListing: true);

  @override
  Uri get fallbackLink => website;
}
