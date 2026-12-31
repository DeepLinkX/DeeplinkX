import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('typed actions retain destination identity and reject malformed fields', () {
    expect(
      Behance.openProject(projectId: '123', title: 'Example').website,
      Uri.parse('https://www.behance.net/gallery/123/Example'),
    );
    expect(() => Behance.openProject(projectId: '../bad', title: 'Example'), throwsArgumentError);
    expect(Behance.openCreator(creator: 'example').website, Uri.parse('https://www.behance.net/example'));
    expect(() => Behance.openCreator(creator: '../bad'), throwsArgumentError);
    expect(
      Patreon.openPost(slug: 'example', postId: '123').website,
      Uri.parse('https://www.patreon.com/posts/example-123'),
    );
    expect(() => Patreon.openPost(slug: '../bad', postId: '123'), throwsArgumentError);
    expect(Patreon.openCreator(creator: 'example').website, Uri.parse('https://www.patreon.com/example'));
    expect(() => Patreon.openCreator(creator: '../bad'), throwsArgumentError);
  });
}
