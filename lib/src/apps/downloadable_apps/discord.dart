import 'package:deeplink_x/src/core/core.dart';

/// Discord destination. Uses the target platform’s registered handler.
final class Discord extends ProviderDestination implements Fallbackable {
  Discord._(Uri link)
    : super('discord', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
        PlatformType.macos: link.replace(scheme: 'discord'),
        PlatformType.windows: link.replace(scheme: 'discord'),
        PlatformType.linux: link.replace(scheme: 'discord'),
      }, androidPackageName: 'com.discord');

  /// Builds the message destination for Discord.
  factory Discord.openMessage({required String serverId, required String channelId, required String messageId}) {
    if (!RegExp(r'^[1-9][0-9]*$').hasMatch(serverId) ||
        !RegExp(r'^[1-9][0-9]*$').hasMatch(channelId) ||
        !RegExp(r'^[1-9][0-9]*$').hasMatch(messageId)) {
      throw ArgumentError('Invalid Discord destination.');
    }
    return Discord._(Uri.parse('https://discord.com/channels/$serverId/$channelId/$messageId'));
  }

  /// Builds the channel destination for Discord.
  factory Discord.openChannel({required String serverId, required String channelId}) {
    if (!RegExp(r'^[1-9][0-9]*$').hasMatch(serverId) || !RegExp(r'^[1-9][0-9]*$').hasMatch(channelId)) {
      throw ArgumentError('Invalid Discord destination.');
    }
    return Discord._(Uri.parse('https://discord.com/channels/$serverId/$channelId'));
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('discord', appleId: '985746746', playListing: true);

  @override
  Uri get fallbackLink => website;
}
