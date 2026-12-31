part of 'named_mail.dart';

/// Opens AquaMail by its platform-specific identity.
final class AquaMail extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  AquaMail.open()
    : super(
        'aqua_mail',
        'org.kman.AquaMail',
        'https://www.aqua-mail.com/',
        null,
        '1633468505',
        const <PlatformType, String>{},
        true,
      );

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(AquaMail.open(), draft, allowDesktopArguments);
}
