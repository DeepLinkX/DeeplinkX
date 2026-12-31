part of 'named_mail.dart';

/// Opens Mailspring by its platform-specific identity.
final class Mailspring extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  Mailspring.open()
    : super('mailspring', null, 'https://www.getmailspring.com/', null, null, const <PlatformType, String>{
        PlatformType.macos: '/Applications/Mailspring.app',
        PlatformType.windows: 'C:/Program Files/Mailspring/mailspring.exe',
        PlatformType.linux: '/usr/bin/mailspring',
      }, false);

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(Mailspring.open(), draft, allowDesktopArguments);
}
