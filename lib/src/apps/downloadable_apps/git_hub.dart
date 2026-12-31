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

  /// Opens a file at a single-segment branch, tag or commit SHA.
  ///
  /// Supply unescaped file names, one per path segment. Use a commit SHA
  /// to avoid ambiguity when the branch name itself contains slashes.
  factory GitHub.openFile({
    required String owner,
    required String repository,
    required String ref,
    required List<String> pathSegments,
  }) {
    final repo = GitHub.openRepository(owner: owner, repository: repository);
    if (!RegExp(r'^[A-Za-z0-9_][A-Za-z0-9_.-]*$').hasMatch(ref) ||
        ref.contains('..') ||
        ref.endsWith('.') ||
        ref.endsWith('.lock') ||
        pathSegments.isEmpty ||
        pathSegments.any(
          (segment) =>
              segment.trim().isEmpty ||
              segment == '.' ||
              segment == '..' ||
              RegExp(r'[\\/\x00-\x1F\x7F]').hasMatch(segment),
        )) {
      throw ArgumentError('Invalid GitHub file reference or path.');
    }
    return GitHub._(repo.website.replace(pathSegments: [...repo.website.pathSegments, 'blob', ref, ...pathSegments]));
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('git_hub', appleId: '1477376905', playListing: true);

  @override
  Uri get fallbackLink => website;
}
