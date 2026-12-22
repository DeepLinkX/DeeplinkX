import 'package:deeplink_x/src/core/core.dart';

/// IGap destination. Confirm the installed edition handles the link.
final class IGap extends ProviderDestination implements Fallbackable {
  IGap._(Uri link)
    : super('igap', link, {PlatformType.android: link, PlatformType.ios: link}, androidPackageName: 'net.igap');

  /// Opens an existing IGap link without creating a share or changing access.
  factory IGap.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'igap.net'}.contains(link.host) ||
        link.pathSegments.where((part) => part.isNotEmpty).isEmpty) {
      throw ArgumentError('Expected an HTTPS IGap destination.');
    }
    return IGap._(link);
  }

  @override
  Uri get fallbackLink => website;
}
