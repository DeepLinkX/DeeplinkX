import 'package:deeplink_x/src/core/core.dart';

/// Mastodon destination. Confirm the installed edition handles the link.
final class Mastodon extends ProviderDestination implements Fallbackable {
  Mastodon._(Uri link)
    : super('mastodon', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'org.joinmastodon.android');

  /// Opens an existing Mastodon link without creating a share or changing access.
  factory Mastodon.openLink({required Uri instance, required Uri link}) {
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
        link.pathSegments.where((part) => part.isNotEmpty).isEmpty) {
      throw ArgumentError('Expected an HTTPS Mastodon destination.');
    }
    return Mastodon._(link);
  }

  @override
  Uri get fallbackLink => website;
}
