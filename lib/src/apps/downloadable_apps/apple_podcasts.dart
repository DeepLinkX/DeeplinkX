import 'package:deeplink_x/src/core/core.dart';

/// ApplePodcasts destination. Confirm the installed edition handles the link.
final class ApplePodcasts extends ProviderDestination implements Fallbackable {
  ApplePodcasts._(Uri link)
    : super('apple_podcasts', link, {PlatformType.ios: link, PlatformType.macos: link.replace(scheme: 'podcasts')});

  /// Opens an existing ApplePodcasts link without creating a share or changing access.
  factory ApplePodcasts.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'podcasts.apple.com'}.contains(link.host) ||
        !RegExp('^/[^/]+/podcast/.+').hasMatch(link.path)) {
      throw ArgumentError('Expected an HTTPS ApplePodcasts destination.');
    }
    return ApplePodcasts._(link);
  }

  @override
  Uri get fallbackLink => website;
}
