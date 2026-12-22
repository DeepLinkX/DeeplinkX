import 'package:deeplink_x/src/core/core.dart';

/// Notion destination. Confirm the installed edition handles the link.
final class Notion extends ProviderDestination implements Fallbackable {
  Notion._(Uri link)
    : super('notion', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
        PlatformType.macos: link.replace(scheme: 'notion'),
        PlatformType.windows: link.replace(scheme: 'notion'),
      }, androidPackageName: 'notion.id');

  /// Opens an existing Notion link without creating a share or changing access.
  factory Notion.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'www.notion.so', 'notion.so'}.contains(link.host) ||
        !RegExp('^/[^/]+').hasMatch(link.path)) {
      throw ArgumentError('Expected an HTTPS Notion destination.');
    }
    return Notion._(link);
  }

  @override
  Uri get fallbackLink => website;
}
