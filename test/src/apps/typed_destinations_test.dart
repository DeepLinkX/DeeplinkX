import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('file names cannot escape the selected repository or become a fragment', () {
    GitHub file(String ref, List<String> segments) =>
        GitHub.openFile(owner: 'DeepLinkX', repository: 'DeeplinkX', ref: ref, pathSegments: segments);
    final names = ['lib', 'نام #1?.dart'];
    final action = file('master', names);
    names.clear();
    expect(action.website.pathSegments, ['DeepLinkX', 'DeeplinkX', 'blob', 'master', 'lib', 'نام #1?.dart']);
    expect(action.website.hasFragment || action.website.hasQuery, isFalse);
    expect(action.nativeLinks[PlatformType.android], action.website);
    expect(action.fallbackLink, action.website);
    expect(
      file('18b4282', ['README.md']).website.toString(),
      'https://github.com/DeepLinkX/DeeplinkX/blob/18b4282/README.md',
    );
    for (final ref in ['', '..', 'a..b', 'feature/file', 'tag.lock', 'branch.']) {
      expect(() => file(ref, ['file']), throwsArgumentError);
    }
    for (final path in [
      <String>[],
      ['.'],
      ['..'],
      [''],
      ['a/b'],
      [r'a\b'],
      ['\n'],
    ]) {
      expect(() => file('main', path), throwsArgumentError);
    }
  });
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
