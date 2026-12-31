import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('typed actions retain destination identity and reject malformed fields', () {
    expect(Weibo.openPost(ownerId: '123', postId: 'abc').website, Uri.parse('https://weibo.com/123/abc'));
    expect(() => Weibo.openPost(ownerId: '../bad', postId: 'abc'), throwsArgumentError);
    expect(Weibo.openProfile(userId: '123').website, Uri.parse('https://weibo.com/u/123'));
    expect(() => Weibo.openProfile(userId: '../bad'), throwsArgumentError);
    expect(VK.openPost(ownerId: '123', postId: '456').website, Uri.parse('https://vk.com/wall123_456'));
    expect(() => VK.openPost(ownerId: '../bad', postId: '456'), throwsArgumentError);
    expect(VK.openProfile(userId: '123').website, Uri.parse('https://vk.com/id123'));
    expect(() => VK.openProfile(userId: '../bad'), throwsArgumentError);
    expect(VK.openCommunity(communityId: '123').website, Uri.parse('https://vk.com/club123'));
    expect(() => VK.openCommunity(communityId: '../bad'), throwsArgumentError);
  });
}
