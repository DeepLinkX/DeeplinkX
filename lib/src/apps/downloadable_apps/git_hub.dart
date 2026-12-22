import 'package:deeplink_x/src/core/core.dart';

/// GitHub destination. Confirm the installed edition handles the link.
final class GitHub extends ProviderDestination implements Fallbackable {
  GitHub._(Uri link)
    : super('git_hub', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.github.android');

  /// Opens an existing GitHub link without creating a share or changing access.
  factory GitHub.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'github.com', 'www.github.com'}.contains(link.host) ||
        !RegExp(r'^/[a-zA-Z0-9-]+(?:/[a-zA-Z0-9_.-]+(?:/(?:issues|pull)/[1-9][0-9]*|/[a-zA-Z0-9_.-]+/blob/.+)?)?/?$')
            .hasMatch(link.path)) {
      throw ArgumentError('Expected an HTTPS GitHub destination.');
    }
    return GitHub._(link);
  }

  /// Opens a GitHub user or organization.
  factory GitHub.openProfile({required String username}) {
    if (!RegExp(r'^[A-Za-z0-9][A-Za-z0-9-]{0,38}$').hasMatch(username)) {
      throw ArgumentError('Invalid username');
    }
    return GitHub.openLink(link: Uri.https('github.com', '/$username'));
  }

  @override
  Uri get fallbackLink => website;
}
