import 'package:deeplink_x/src/core/core.dart';

/// Discord destination. Confirm the installed edition handles the link.
final class Discord extends ProviderDestination implements Fallbackable {
  Discord._(Uri link)
    : super('discord', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
        PlatformType.macos: link.replace(scheme: 'discord'),
        PlatformType.windows: link.replace(scheme: 'discord'),
        PlatformType.linux: link.replace(scheme: 'discord'),
      }, androidPackageName: 'com.discord');

  /// Opens an existing Discord link without creating a share or changing access.
  factory Discord.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'discord.com', 'discord.gg'}.contains(link.host) ||
        !RegExp('^/[^/]+').hasMatch(link.path)) {
      throw ArgumentError('Expected an HTTPS Discord destination.');
    }
    return Discord._(link);
  }

  @override
  Uri get fallbackLink => website;
}
