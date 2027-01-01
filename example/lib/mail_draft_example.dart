import 'package:deeplink_x/deeplink_x.dart';

/// Example entry point for a user-initiated action.
Uri composeLink(String subject) => MailDraft(to: ['support@example.com'], subject: subject).toUri();
