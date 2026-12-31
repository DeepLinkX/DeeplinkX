import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('remote identity uses the home server and its post ID', () {
    final local = Uri.parse('https://view.example/');
    final home = Uri.https('home.example');
    expect(
      Mastodon.openPost(instance: local, homeInstance: home, username: 'name', postId: '23').website.toString(),
      'https://home.example/@name/23',
    );
    expect(
      Pixelfed.openProfile(instance: local, homeInstance: home, username: 'name').website.toString(),
      'https://home.example/name',
    );
    for (final invalid in [
      'https://a..example',
      'https://home.example/?token=a',
      'https://-bad.example',
      'https://home.example/a',
    ]) {
      expect(
        () => Mastodon.openProfile(instance: local, homeInstance: Uri.parse(invalid), username: 'name'),
        throwsArgumentError,
      );
    }
  });
  test('typed actions retain destination identity and reject malformed fields', () {
    expect(
      Mastodon.openPost(instance: Uri.https('mastodon.social'), username: 'example', postId: '123').website,
      Uri.parse('https://mastodon.social/@example/123'),
    );
    expect(
      () => Mastodon.openPost(instance: Uri.https('mastodon.social'), username: '../bad', postId: '123'),
      throwsArgumentError,
    );
    expect(
      () =>
          Mastodon.openPost(instance: Uri.parse('https://user@other.example/path'), username: 'example', postId: '123'),
      throwsArgumentError,
    );
    expect(
      Mastodon.openProfile(instance: Uri.https('mastodon.social'), username: 'example').website,
      Uri.parse('https://mastodon.social/@example'),
    );
    expect(() => Mastodon.openProfile(instance: Uri.https('mastodon.social'), username: '../bad'), throwsArgumentError);
    expect(
      () => Mastodon.openProfile(instance: Uri.parse('https://user@other.example/path'), username: 'example'),
      throwsArgumentError,
    );
    expect(
      Pixelfed.openPost(instance: Uri.https('pixelfed.social'), username: 'example', postId: '123').website,
      Uri.parse('https://pixelfed.social/p/example/123'),
    );
    expect(
      () => Pixelfed.openPost(instance: Uri.https('pixelfed.social'), username: '../bad', postId: '123'),
      throwsArgumentError,
    );
    expect(
      () =>
          Pixelfed.openPost(instance: Uri.parse('https://user@other.example/path'), username: 'example', postId: '123'),
      throwsArgumentError,
    );
    expect(
      Pixelfed.openProfile(instance: Uri.https('pixelfed.social'), username: 'example').website,
      Uri.parse('https://pixelfed.social/example'),
    );
    expect(() => Pixelfed.openProfile(instance: Uri.https('pixelfed.social'), username: '../bad'), throwsArgumentError);
    expect(
      () => Pixelfed.openProfile(instance: Uri.parse('https://user@other.example/path'), username: 'example'),
      throwsArgumentError,
    );
  });
}
