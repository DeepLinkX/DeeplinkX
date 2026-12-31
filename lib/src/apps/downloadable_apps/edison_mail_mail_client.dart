part of 'named_mail.dart';

/// Opens EdisonMail by its platform-specific identity.
final class EdisonMail extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  EdisonMail.open()
    : super(
        'edison_mail',
        'com.easilydo.mail',
        'https://www.edisonmail.com/',
        null,
        '922793622',
        const <PlatformType, String>{PlatformType.macos: '/Applications/Edison Mail.app'},
        true,
      );

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(EdisonMail.open(), draft, allowDesktopArguments);
}
