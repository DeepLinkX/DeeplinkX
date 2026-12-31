part of 'named_mail.dart';

/// Opens YahooMail by its platform-specific identity.
final class YahooMail extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  YahooMail.open()
    : super(
        'yahoo_mail',
        'com.yahoo.mobile.client.android.mail',
        'https://mail.yahoo.com/',
        'ymail',
        '577586159',
        const <PlatformType, String>{},
        false,
      );

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(YahooMail.open(), draft, allowDesktopArguments);
}
