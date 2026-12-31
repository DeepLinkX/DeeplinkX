import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('typed actions retain destination identity and reject malformed fields', () {
    expect(
      Notion.openBlock(title: 'Example', pageId: '0123456789abcdef0123456789abcdef', blockId: 'block').website,
      Uri.parse('https://www.notion.so/Example-0123456789abcdef0123456789abcdef#block'),
    );
    expect(
      () => Notion.openBlock(title: '../bad', pageId: '0123456789abcdef0123456789abcdef', blockId: 'block'),
      throwsArgumentError,
    );
    expect(
      Notion.openPage(pageId: '0123456789abcdef0123456789abcdef').website,
      Uri.parse('https://www.notion.so/0123456789abcdef0123456789abcdef'),
    );
    expect(() => Notion.openPage(pageId: '../bad'), throwsArgumentError);
    expect(
      MicrosoftTeams.openMessage(threadId: 'example', messageId: '123').website,
      Uri.parse('https://teams.microsoft.com/l/message/example/123'),
    );
    expect(() => MicrosoftTeams.openMessage(threadId: '../bad', messageId: '123'), throwsArgumentError);
  });
}
