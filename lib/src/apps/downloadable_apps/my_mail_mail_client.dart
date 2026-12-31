part of 'named_mail.dart';

/// Opens MyMail by its platform-specific identity.
final class MyMail extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  MyMail.open()
    : super('my_mail', null, 'https://mymail.my.com/', null, '722120997', const <PlatformType, String>{}, true);

  /// Returns a draft with no eligible hosts. Use open() for iOS app access.
  /// Draft fields never leave the caller through this client.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(MyMail.open(), draft, allowDesktopArguments);
}
