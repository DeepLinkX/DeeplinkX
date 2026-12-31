part of 'named_mail.dart';

/// Opens WebDeMail by its platform-specific identity.
final class WebDeMail extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  WebDeMail.open()
    : super(
        'web_de_mail',
        'de.web.mobile.android.mail',
        'https://web.de/',
        null,
        '368948250',
        const <PlatformType, String>{},
        true,
      );

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(WebDeMail.open(), draft, allowDesktopArguments);
}
