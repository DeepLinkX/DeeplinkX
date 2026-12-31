import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('typed actions retain destination identity and reject malformed fields', () {
    expect(
      GitHub.openIssue(owner: 'DeepLinkX', repository: 'DeeplinkX', issueNumber: '1').website,
      Uri.parse('https://github.com/DeepLinkX/DeeplinkX/issues/1'),
    );
    expect(() => GitHub.openIssue(owner: '../bad', repository: 'DeeplinkX', issueNumber: '1'), throwsArgumentError);
    expect(
      GitHub.openRepository(owner: 'DeepLinkX', repository: 'DeeplinkX').website,
      Uri.parse('https://github.com/DeepLinkX/DeeplinkX'),
    );
    expect(() => GitHub.openRepository(owner: '../bad', repository: 'DeeplinkX'), throwsArgumentError);
    expect(
      GitHub.openPullRequest(owner: 'DeepLinkX', repository: 'DeeplinkX', number: '1').website,
      Uri.parse('https://github.com/DeepLinkX/DeeplinkX/pull/1'),
    );
    expect(() => GitHub.openPullRequest(owner: '../bad', repository: 'DeeplinkX', number: '1'), throwsArgumentError);
    expect(GitHub.openProfile(username: 'example').website, Uri.parse('https://github.com/example'));
    expect(() => GitHub.openProfile(username: '../bad'), throwsArgumentError);
  });
}
