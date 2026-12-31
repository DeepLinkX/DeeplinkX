part of 'named_mail.dart';

/// Opens Fastmail by its platform-specific identity.
final class Fastmail extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  Fastmail.open()
    : super(
        'fastmail',
        'com.fastmail.app',
        'https://app.fastmail.com/',
        'fastmail',
        '931370077',
        const <PlatformType, String>{},
        false,
      );

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(Fastmail.open(), draft, allowDesktopArguments);
}
