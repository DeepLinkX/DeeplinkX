part of 'named_mail.dart';

/// Opens Hushmail by its platform-specific identity.
final class Hushmail extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  Hushmail.open()
    : super('hushmail', null, 'https://www.hushmail.com/', null, '1008495364', const <PlatformType, String>{}, true);

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(Hushmail.open(), draft, allowDesktopArguments);
}
