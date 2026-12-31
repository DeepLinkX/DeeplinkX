part of 'named_mail.dart';

/// Opens Mailbird by its platform-specific identity.
final class Mailbird extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  Mailbird.open()
    : super('mailbird', null, 'https://www.getmailbird.com/', null, null, const <PlatformType, String>{
        PlatformType.macos: '/Applications/Mailbird.app',
        PlatformType.windows: 'C:/Program Files/Mailbird/Mailbird.exe',
      }, false);

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(Mailbird.open(), draft, allowDesktopArguments);
}
