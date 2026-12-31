import 'package:deeplink_x/src/core/interfaces/app_action_interface.dart';
import 'package:deeplink_x/src/core/interfaces/downloadable_app_interface.dart';
import 'package:deeplink_x/src/core/mail_draft.dart';

/// A supported email client that can be opened without composing a message.
abstract interface class MailApp implements DownloadableApp {}

/// A named mail action that preserves the complete user-supplied draft.
abstract interface class MailComposeAction implements AppAction {
  /// The message to hand to the requested client.
  MailDraft get draft;
}
