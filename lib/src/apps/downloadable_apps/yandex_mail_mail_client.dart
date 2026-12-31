part of 'named_mail.dart';

/// Opens YandexMail by its platform-specific identity.
final class YandexMail extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  YandexMail.open()
    : super(
        'yandex_mail',
        'ru.yandex.mail',
        'https://mail.yandex.ru/',
        null,
        '441785419',
        const <PlatformType, String>{},
        true,
      );

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(YandexMail.open(), draft, allowDesktopArguments);
}
