part of 'named_mail.dart';

/// Opens MailCom by its platform-specific identity.
final class MailCom extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  MailCom.open()
    : super(
        'mail_com',
        'com.mail.mobile.android.mail',
        'https://www.mail.com/',
        null,
        '461316429',
        const <PlatformType, String>{},
        true,
      );

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(MailCom.open(), draft, allowDesktopArguments);
}
