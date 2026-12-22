import 'package:deeplink_x/src/core/core.dart';

/// AppleMusic destination. Confirm the installed edition handles the link.
final class AppleMusic extends ProviderDestination implements Fallbackable {
  AppleMusic._(Uri link)
    : super('apple_music', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
        PlatformType.macos: link.replace(scheme: 'music'),
      }, androidPackageName: 'com.apple.android.music');

  /// Opens an existing AppleMusic link without creating a share or changing access.
  factory AppleMusic.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'music.apple.com'}.contains(link.host) ||
        !RegExp('^/[^/]+/(album|song|playlist|artist)/.+').hasMatch(link.path)) {
      throw ArgumentError('Expected an HTTPS AppleMusic destination.');
    }
    return AppleMusic._(link);
  }

  @override
  Uri get fallbackLink => website;
}
