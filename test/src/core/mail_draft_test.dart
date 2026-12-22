import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('mail draft encodes fields once and rejects header injection', () {
    final input = ['a+tag@example.com', 'b@example.org'];
    final draft = MailDraft(
      to: input,
      cc: ['c@example.com'],
      bcc: ['d@example.com'],
      subject: 'A & B',
      body: 'Hi\nسلام',
    );
    input.clear();
    final uri = draft.toUri();
    expect(uri.toString(), contains('a%2Btag@example.com,b@example.org'));
    expect(uri.toString(), contains('subject=A%20%26%20B'));
    expect(uri.queryParameters['body'], 'Hi\r\nسلام');
    expect(uri.queryParameters['cc'], 'c@example.com');
    expect(uri.queryParameters['bcc'], 'd@example.com');
    expect(MailDraft().toUri().toString(), 'mailto:');
    expect(() => MailDraft(to: ['x@a\nbcc:b@c']), throwsArgumentError);
    expect(() => MailDraft(subject: 'foo\r\nbcc:user@example.com'), throwsArgumentError);
    expect(draft.to.clear, throwsUnsupportedError);
  });
}
