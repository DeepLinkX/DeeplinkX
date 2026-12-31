part of 'named_mail.dart';

/// Opens ZohoMail by its platform-specific identity.
final class ZohoMail extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  ZohoMail.open()
    : super('zoho_mail', 'com.zoho.mail', 'https://mail.zoho.com/', null, '909262651', const <PlatformType, String>{
        PlatformType.macos: '/Applications/Zoho Mail - Desktop.app',
        PlatformType.windows: 'C:/Program Files/Zoho Mail - Desktop/Zoho Mail - Desktop.exe',
        PlatformType.linux: '/usr/bin/zoho-mail-desktop',
      }, true);

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(ZohoMail.open(), draft, allowDesktopArguments);
}
