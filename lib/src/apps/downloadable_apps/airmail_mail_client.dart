part of 'named_mail.dart';

/// Opens Airmail by its platform-specific identity.
final class Airmail extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  Airmail.open()
    : super('airmail', null, 'https://airmailapp.com/', 'airmail', '993160329', const <PlatformType, String>{
        PlatformType.macos: '/Applications/Airmail.app',
      }, false);

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(Airmail.open(), draft, allowDesktopArguments);
}
