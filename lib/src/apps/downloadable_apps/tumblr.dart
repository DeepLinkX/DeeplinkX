import 'package:deeplink_x/src/core/core.dart';

/// Tumblr destination. Uses the target platform’s registered handler.
final class Tumblr extends ProviderDestination implements Fallbackable {
  Tumblr._(Uri link)
    : super('tumblr', link, {PlatformType.android: link, PlatformType.ios: link}, androidPackageName: 'com.tumblr');

  /// Builds the post destination for Tumblr.
  factory Tumblr.openPost({required String blog, required String postId}) {
    if (!RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(blog) || !RegExp(r'^[1-9][0-9]*$').hasMatch(postId)) {
      throw ArgumentError('Invalid Tumblr destination.');
    }
    return Tumblr._(Uri.parse('https://www.tumblr.com/$blog/$postId'));
  }

  /// Prepares a link post without submitting it.
  static TumblrShareAction shareLink({required Uri url, String? title, String? caption}) {
    if (!url.isScheme('https') || url.host.isEmpty || url.userInfo.isNotEmpty) {
      throw ArgumentError('Expected an HTTPS URL.');
    }
    return TumblrShareAction._(
      Uri.https('www.tumblr.com', '/widgets/share/tool', {
        'posttype': 'link',
        'canonicalUrl': url.toString(),
        'title': ?title,
        'caption': ?caption,
      }),
    );
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('tumblr', appleId: '305343404', playListing: true);

  @override
  Uri get fallbackLink => website;
}

/// A share composer kept separate from post navigation.
final class TumblrShareAction extends Tumblr implements ShareAction {
  TumblrShareAction._(super.link) : super._();
}
