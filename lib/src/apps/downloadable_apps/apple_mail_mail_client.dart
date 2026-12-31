part of 'named_mail.dart';

/// Opens AppleMail by its platform-specific identity.
final class AppleMail extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  AppleMail.open()
    : super('apple_mail', null, 'https://www.icloud.com/mail/', 'message', '1108187098', const <PlatformType, String>{
        PlatformType.macos: '/System/Applications/Mail.app',
      }, false);

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(AppleMail.open(), draft, allowDesktopArguments);
}
