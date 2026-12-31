part of 'named_mail.dart';

/// Opens TutaMail by its platform-specific identity.
final class TutaMail extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  TutaMail.open()
    : super('tuta_mail', 'de.tutao.tutanota', 'https://app.tuta.com/', null, '922429609', const <PlatformType, String>{
        PlatformType.macos: '/Applications/Tuta Mail.app',
        PlatformType.windows: 'C:/Program Files/Tuta Mail/Tuta Mail.exe',
        PlatformType.linux: '/usr/bin/tutanota-desktop',
      }, true);

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(TutaMail.open(), draft, allowDesktopArguments);
}
