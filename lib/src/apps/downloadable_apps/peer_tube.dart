import 'package:deeplink_x/src/core/core.dart';

/// PeerTube destination. Confirm the installed edition handles the link.
final class PeerTube extends ProviderDestination implements Fallbackable {
  PeerTube._(Uri link)
    : super('peer_tube', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'org.framasoft.peertube');

  /// Opens an existing PeerTube link without creating a share or changing access.
  factory PeerTube.openLink({required Uri instance, required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !instance.isScheme('https') ||
        instance.host.isEmpty ||
        instance.userInfo.isNotEmpty ||
        instance.hasQuery ||
        instance.hasFragment ||
        link.origin != instance.origin ||
        instance.pathSegments.isNotEmpty ||
        !RegExp('^/(w|videos/watch|c|a)/.+').hasMatch(link.path)) {
      throw ArgumentError('Expected an HTTPS PeerTube destination.');
    }
    return PeerTube._(link);
  }

  @override
  Uri get fallbackLink => website;
}
