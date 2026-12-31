import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('typed actions retain destination identity and reject malformed fields', () {
    expect(
      Lemon8.openArticle(username: 'example', articleId: '123').website,
      Uri.parse('https://www.lemon8-app.com/@example/123'),
    );
    expect(() => Lemon8.openArticle(username: '../bad', articleId: '123'), throwsArgumentError);
    expect(RedNote.openNote(noteId: 'example').website, Uri.parse('https://www.xiaohongshu.com/explore/example'));
    expect(() => RedNote.openNote(noteId: '../bad'), throwsArgumentError);
  });
}
