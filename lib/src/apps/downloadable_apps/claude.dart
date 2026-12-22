import 'package:deeplink_x/src/core/core.dart';

/// Claude destination. Confirm the installed edition handles the link.
final class Claude extends ProviderDestination implements Fallbackable {
  Claude._(Uri link)
    : super('claude', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.anthropic.claude');

  /// Opens an existing Claude link without creating a share or changing access.
  factory Claude.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'claude.ai'}.contains(link.host) ||
        !RegExp(r'^/share/[a-zA-Z0-9_-]+$').hasMatch(link.path)) {
      throw ArgumentError('Expected an HTTPS Claude destination.');
    }
    return Claude._(link);
  }

  @override
  Uri get fallbackLink => website;
}
