import 'package:deeplink_x/src/core/core.dart';

/// Torob destination. Confirm the installed edition handles the link.
final class Torob extends ProviderDestination implements Fallbackable {
  Torob._(Uri link)
    : super('torob', link, {PlatformType.android: link, PlatformType.ios: link}, androidPackageName: 'ir.torob');

  /// Opens an existing Torob link without creating a share or changing access.
  factory Torob.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'torob.com'}.contains(link.host) ||
        !RegExp('^/(p|shop|search)/.+').hasMatch(link.path)) {
      throw ArgumentError('Expected an HTTPS Torob destination.');
    }
    return Torob._(link);
  }

  @override
  Uri get fallbackLink => website;
}
