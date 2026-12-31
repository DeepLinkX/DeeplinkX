part of 'named_mail.dart';

/// Opens MailRu by its platform-specific identity.
final class MailRu extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  MailRu.open()
    : super('mail_ru', 'ru.mail.mailapp', 'https://e.mail.ru/', null, null, const <PlatformType, String>{}, true);

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(MailRu.open(), draft, allowDesktopArguments);
}
