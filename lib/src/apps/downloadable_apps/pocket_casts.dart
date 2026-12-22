import 'package:deeplink_x/src/core/core.dart';

/// PocketCasts destination. Confirm the installed edition handles the link.
final class PocketCasts extends ProviderDestination implements Fallbackable {
  PocketCasts._(Uri link)
    : super('pocket_casts', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'au.com.shiftyjelly.pocketcasts');

  /// Opens an existing PocketCasts link without creating a share or changing access.
  factory PocketCasts.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'pca.st', 'pocketcasts.com'}.contains(link.host) ||
        link.pathSegments.where((part) => part.isNotEmpty).isEmpty) {
      throw ArgumentError('Expected an HTTPS PocketCasts destination.');
    }
    return PocketCasts._(link);
  }

  @override
  Uri get fallbackLink => website;
}
