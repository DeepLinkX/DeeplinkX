import 'package:deeplink_x/src/core/core.dart';

/// SoundCloud destination. Confirm the installed edition handles the link.
final class SoundCloud extends ProviderDestination implements Fallbackable {
  SoundCloud._(Uri link)
    : super('sound_cloud', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.soundcloud.android');

  /// Opens an existing SoundCloud link without creating a share or changing access.
  factory SoundCloud.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'soundcloud.com', 'on.soundcloud.com'}.contains(link.host) ||
        link.pathSegments.where((part) => part.isNotEmpty).isEmpty) {
      throw ArgumentError('Expected an HTTPS SoundCloud destination.');
    }
    return SoundCloud._(link);
  }

  @override
  Uri get fallbackLink => website;
}
