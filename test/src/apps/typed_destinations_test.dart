import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('typed actions retain destination identity and reject malformed fields', () {
    expect(Medium.openProfile(username: 'example').website, Uri.parse('https://medium.com/@example'));
    expect(() => Medium.openProfile(username: '../bad'), throwsArgumentError);
    expect(
      Medium.openStory(publication: 'example', story: 'story-123').website,
      Uri.parse('https://medium.com/example/story-123'),
    );
    expect(() => Medium.openStory(publication: '../bad', story: 'story-123'), throwsArgumentError);
    expect(Tumblr.openPost(blog: 'example', postId: '123').website, Uri.parse('https://www.tumblr.com/example/123'));
    expect(() => Tumblr.openPost(blog: '../bad', postId: '123'), throwsArgumentError);
  });
}
