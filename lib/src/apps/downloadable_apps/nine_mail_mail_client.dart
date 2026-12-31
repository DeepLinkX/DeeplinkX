part of 'named_mail.dart';

/// Opens NineMail by its platform-specific identity.
final class NineMail extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  NineMail.open()
    : super(
        'nine_mail',
        'com.ninefolders.hd3',
        'https://www.9folders.com/',
        null,
        null,
        const <PlatformType, String>{},
        false,
      );

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(NineMail.open(), draft, allowDesktopArguments);
}
