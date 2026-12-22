import 'package:deeplink_x/src/core/core.dart';

/// MicrosoftTeams destination. Confirm the installed edition handles the link.
final class MicrosoftTeams extends ProviderDestination implements Fallbackable {
  MicrosoftTeams._(Uri link)
    : super('microsoft_teams', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
        PlatformType.windows: link.replace(scheme: 'msteams'),
        PlatformType.macos: link.replace(scheme: 'msteams'),
      }, androidPackageName: 'com.microsoft.teams');

  /// Opens an existing MicrosoftTeams link without creating a share or changing access.
  factory MicrosoftTeams.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'teams.microsoft.com', 'teams.live.com'}.contains(link.host) ||
        !RegExp('^/l/(message|channel|chat|meetup-join)/.+').hasMatch(link.path)) {
      throw ArgumentError('Expected an HTTPS MicrosoftTeams destination.');
    }
    return MicrosoftTeams._(link);
  }

  @override
  Uri get fallbackLink => website;
}
