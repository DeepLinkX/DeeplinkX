import 'package:deeplink_x/src/core/core.dart';

/// TelegramDestination destination. Confirm the installed edition handles the link.
final class TelegramDestination extends ProviderDestination implements Fallbackable {
  TelegramDestination._(Uri link)
    : super('telegram_destination', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
        PlatformType.windows: _native(link),
        PlatformType.macos: _native(link),
        PlatformType.linux: _native(link),
      }, androidPackageName: 'org.telegram.messenger');

  /// Opens an existing TelegramDestination link without creating a share or changing access.
  factory TelegramDestination.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasQuery ||
        link.hasFragment ||
        link.hasPort ||
        !const {'t.me'}.contains(link.host) ||
        !RegExp(r'^/(?:[A-Za-z][A-Za-z0-9_]{3,31}(?:/[1-9][0-9]*)?|[+][A-Za-z0-9_-]+)$').hasMatch(link.path)) {
      throw ArgumentError('Expected an HTTPS TelegramDestination destination.');
    }
    return TelegramDestination._(link);
  }

  /// Public group or channel message.
  factory TelegramDestination.message({required String username, required int messageId}) =>
      TelegramDestination.openLink(link: Uri.https('t.me', '/$username/$messageId'));

  /// Invitation to preview in the selected client.
  factory TelegramDestination.invitation({required String token}) =>
      TelegramDestination.openLink(link: Uri.https('t.me', '/+$token'));

  static Uri _native(Uri link) => link.pathSegments.first.startsWith('+')
      ? Uri(scheme: 'tg', host: 'join', queryParameters: {'invite': link.pathSegments.first.substring(1)})
      : Uri(
          scheme: 'tg',
          host: 'resolve',
          queryParameters: {
            'domain': link.pathSegments.first,
            if (link.pathSegments.length == 2) 'post': link.pathSegments.last,
          },
        );
  @override
  Uri get fallbackLink => website;
}
