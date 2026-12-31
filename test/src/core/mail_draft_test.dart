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

  test('preserves repeated addresses, literal percent and mixed line endings', () {
    final draft = MailDraft(to: ['a@b', 'a@b'], subject: 'C++ 100%', body: 'a\rb\r\nc\nd');
    expect(draft.toUri().path, 'a@b,a@b');
    expect(draft.toUri().queryParameters, {'subject': 'C++ 100%', 'body': 'a\r\nb\r\nc\r\nd'});
    expect(MailDraft(body: '', subject: '').toUri().toString(), 'mailto:');
    for (final invalid in ['', ' ', 'a@b\rcc:foo', 'a@b,c@d', 'a@b\u0000']) {
      expect(() => MailDraft(cc: [invalid]), throwsArgumentError);
      expect(() => MailDraft(bcc: [invalid]), throwsArgumentError);
    }
  });
}
