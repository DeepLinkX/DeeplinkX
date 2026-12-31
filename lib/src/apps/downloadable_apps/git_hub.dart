import 'package:deeplink_x/src/core/core.dart';

/// GitHub destination. Uses the target platform’s registered handler.
final class GitHub extends ProviderDestination implements Fallbackable {
  GitHub._(Uri link)
    : super('git_hub', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.github.android');

  /// Builds the issue destination for GitHub.
  factory GitHub.openIssue({required String owner, required String repository, required String issueNumber}) {
    if (!RegExp(r'^[A-Za-z0-9][A-Za-z0-9-]{0,38}$').hasMatch(owner) ||
        !RegExp(r'^[A-Za-z0-9_-][A-Za-z0-9_.-]*$').hasMatch(repository) ||
        !RegExp(r'^[1-9][0-9]*$').hasMatch(issueNumber)) {
      throw ArgumentError('Invalid GitHub destination.');
    }
    return GitHub._(Uri.parse('https://github.com/$owner/$repository/issues/$issueNumber'));
  }

  /// Builds the repository destination for GitHub.
  factory GitHub.openRepository({required String owner, required String repository}) {
    if (!RegExp(r'^[A-Za-z0-9][A-Za-z0-9-]{0,38}$').hasMatch(owner) ||
        !RegExp(r'^[A-Za-z0-9_-][A-Za-z0-9_.-]*$').hasMatch(repository)) {
      throw ArgumentError('Invalid GitHub destination.');
    }
    return GitHub._(Uri.parse('https://github.com/$owner/$repository'));
  }

  /// Builds the pull request destination for GitHub.
  factory GitHub.openPullRequest({required String owner, required String repository, required String number}) {
    if (!RegExp(r'^[A-Za-z0-9][A-Za-z0-9-]{0,38}$').hasMatch(owner) ||
        !RegExp(r'^[A-Za-z0-9_-][A-Za-z0-9_.-]*$').hasMatch(repository) ||
        !RegExp(r'^[1-9][0-9]*$').hasMatch(number)) {
      throw ArgumentError('Invalid GitHub destination.');
    }
    return GitHub._(Uri.parse('https://github.com/$owner/$repository/pull/$number'));
  }

  /// Builds the profile destination for GitHub.
  factory GitHub.openProfile({required String username}) {
    if (!RegExp(r'^[A-Za-z0-9][A-Za-z0-9-]{0,38}$').hasMatch(username)) {
      throw ArgumentError('Invalid GitHub destination.');
    }
    return GitHub._(Uri.parse('https://github.com/$username'));
  }

  @override
  Uri get fallbackLink => website;
}
