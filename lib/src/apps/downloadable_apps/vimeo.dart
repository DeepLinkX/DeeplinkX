import 'package:deeplink_x/src/core/core.dart';

/// Vimeo destination. Uses the target platform’s registered handler.
final class Vimeo extends ProviderDestination implements Fallbackable {
  Vimeo._(Uri link)
    : super('vimeo', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.vimeo.android.videoapp');

  /// Opens an existing Vimeo link without creating a share or changing access.
  factory Vimeo.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'vimeo.com', 'www.vimeo.com'}.contains(link.host) ||
        !RegExp(r'^/[0-9]+(?:/[^/]+)?/?$').hasMatch(link.path)) {
      throw ArgumentError('Expected an HTTPS Vimeo destination.');
    }
    return Vimeo._(link);
  }

  @override
  Uri get fallbackLink => website;
}
