import 'package:deeplink_x/src/core/core.dart';

/// Tumblr destination. Confirm the installed edition handles the link.
final class Tumblr extends ProviderDestination implements Fallbackable {
  Tumblr._(Uri link)
    : super('tumblr', link, {PlatformType.android: link, PlatformType.ios: link}, androidPackageName: 'com.tumblr');

  /// Opens an existing Tumblr link without creating a share or changing access.
  factory Tumblr.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !(link.host == 'tumblr.com' || link.host.endsWith('.tumblr.com')) ||
        link.pathSegments.where((part) => part.isNotEmpty).isEmpty) {
      throw ArgumentError('Expected an HTTPS Tumblr destination.');
    }
    return Tumblr._(link);
  }

  /// Prepares a link post without submitting it.
  factory Tumblr.shareLink({required Uri url, String? title, String? caption}) {
    if (!url.isScheme('https') || url.host.isEmpty || url.userInfo.isNotEmpty) {
      throw ArgumentError('Expected an HTTPS URL.');
    }
    return Tumblr._(
      Uri.https('www.tumblr.com', '/widgets/share/tool', {
        'posttype': 'link',
        'canonicalUrl': url.toString(),
        'title': ?title,
        'caption': ?caption,
      }),
    );
  }
  @override
  Uri get fallbackLink => website;
}
