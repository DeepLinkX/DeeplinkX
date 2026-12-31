part of 'named_mail.dart';

/// Opens Polymail by its platform-specific identity.
final class Polymail extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  Polymail.open()
    : super('polymail', null, 'https://polymail.io/', null, '1082058386', const <PlatformType, String>{
        PlatformType.macos: '/Applications/Polymail.app',
        PlatformType.windows: 'C:/Program Files/Polymail/Polymail.exe',
      }, true);

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(Polymail.open(), draft, allowDesktopArguments);
}
