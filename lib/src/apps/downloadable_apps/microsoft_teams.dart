import 'package:deeplink_x/src/core/core.dart';

/// MicrosoftTeams destination. Uses the target platform’s registered handler.
final class MicrosoftTeams extends ProviderDestination implements Fallbackable {
  MicrosoftTeams._(Uri link)
    : super('microsoft_teams', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
        PlatformType.windows: link.replace(scheme: 'msteams'),
        PlatformType.macos: link.replace(scheme: 'msteams'),
      }, androidPackageName: 'com.microsoft.teams');

  /// Builds the message destination for MicrosoftTeams.
  factory MicrosoftTeams.openMessage({required String threadId, required String messageId}) {
    if (threadId == '.' ||
        threadId == '..' ||
        !RegExp(r'^[A-Za-z0-9_:@.-]+$').hasMatch(threadId) ||
        !RegExp(r'^[1-9][0-9]*$').hasMatch(messageId)) {
      throw ArgumentError('Invalid MicrosoftTeams destination.');
    }
    return MicrosoftTeams._(Uri.parse('https://teams.microsoft.com/l/message/$threadId/$messageId'));
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('microsoft_teams', appleId: '1113153706', playListing: true);

  @override
  Uri get fallbackLink => website;
}
