/// Plain-text message for a mail composer. Does not send anything.
final class MailDraft {
  /// Creates an immutable snapshot of the recipients and text.
  MailDraft({
    List<String> to = const [],
    List<String> cc = const [],
    List<String> bcc = const [],
    this.subject,
    this.body,
  }) : to = _addresses(to),
       cc = _addresses(cc),
       bcc = _addresses(bcc) {
    if (subject != null && RegExp(r'[\x00-\x1f\x7f]').hasMatch(subject!)) {
      throw ArgumentError('The subject must fit on one line.');
    }
  }

  /// Primary recipients.
  final List<String> to;

  /// Carbon-copy recipients.
  final List<String> cc;

  /// Blind-copy recipients. These addresses are visible in the URI.
  final List<String> bcc;

  /// Optional single-line subject.
  final String? subject;

  /// Optional plain text.
  final String? body;

  static List<String> _addresses(List<String> values) {
    for (final value in values) {
      if (!RegExp(r'^[^@\s,;<>\x00-\x1f\x7f]+@[^@\s,;<>\x00-\x1f\x7f]+$').hasMatch(value)) {
        throw ArgumentError('Expected a plain email address.');
      }
    }
    return List.unmodifiable(values);
  }

  /// Builds a mailto URI without querying a device or opening an app.
  Uri toUri() {
    final recipients = to.map((value) => Uri.encodeComponent(value).replaceAll('%40', '@')).join(',');
    final headers = <String, String>{
      if (cc.isNotEmpty) 'cc': cc.join(','),
      if (bcc.isNotEmpty) 'bcc': bcc.join(','),
      if (subject != null && subject!.isNotEmpty) 'subject': subject!,
      if (body != null && body!.isNotEmpty) 'body': body!.replaceAll(RegExp(r'\r\n?|\n'), '\r\n'),
    };
    final fields = headers.entries.map((e) => '${e.key}=${Uri.encodeComponent(e.value)}').join('&');
    return Uri.parse(fields.isEmpty ? 'mailto:$recipients' : 'mailto:$recipients?$fields');
  }
}
