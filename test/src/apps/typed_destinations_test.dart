import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('typed actions retain destination identity and reject malformed fields', () {
    expect(
      MicrosoftCopilot.openSharedConversation(shareId: 'abc').website,
      Uri.parse('https://copilot.microsoft.com/shares/abc'),
    );
    expect(() => MicrosoftCopilot.openSharedConversation(shareId: '../bad'), throwsArgumentError);
    expect(Gemini.openSharedConversation(shareId: 'abc').website, Uri.parse('https://gemini.google.com/share/abc'));
    expect(() => Gemini.openSharedConversation(shareId: '../bad'), throwsArgumentError);
    expect(Claude.openSharedConversation(shareId: 'abc').website, Uri.parse('https://claude.ai/share/abc'));
    expect(() => Claude.openSharedConversation(shareId: '../bad'), throwsArgumentError);
  });
}
