import 'package:deeplink_x/src/core/enums/platform_type.dart';
import 'package:deeplink_x/src/core/interfaces/app_action_interface.dart';
import 'package:deeplink_x/src/core/interfaces/downloadable_app_interface.dart';
import 'package:deeplink_x/src/core/mail_draft.dart';

/// A supported email client that can be opened without composing a message.
abstract interface class MailApp implements DownloadableApp {}

/// A named mail client with a platform-specific desktop activation target.
abstract interface class DesktopMailApp implements MailApp {
  /// Returns a desktop identity, or null on hosts without this client.
  String? desktopTarget(PlatformType platform);
}

/// A compose request that can be delivered directly to a desktop client.
abstract interface class DesktopMailComposeAction implements DesktopMailApp {
  /// Message to encode as mailto for the selected app only.
  MailDraft get draft;
}

/// A named mail action that preserves the complete user-supplied draft.
abstract interface class MailComposeAction implements AppAction {
  /// The message to hand to the requested client.
  MailDraft get draft;
}
