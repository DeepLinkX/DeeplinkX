import 'package:deeplink_x/deeplink_x.dart';

/// Invoke from a user gesture with the appropriate inputs.
Future<void> showExample() async {
  final client = DeeplinkX();
  final draft = MailDraft(to: ['reader@example.org'], subject: 'Review');
  await client.launchMailComposer([AppleMail.compose(draft: draft, allowDesktopArguments: true)]);
}
