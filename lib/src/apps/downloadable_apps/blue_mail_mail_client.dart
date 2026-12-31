part of 'named_mail.dart';

/// Opens BlueMail by its platform-specific identity.
final class BlueMail extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  BlueMail.open()
    : super('blue_mail', 'me.bluemail.mail', 'https://bluemail.me/', null, '1063729305', const <PlatformType, String>{
        PlatformType.macos: '/Applications/BlueMail.app',
        PlatformType.windows: 'C:/Program Files/BlueMail/BlueMail.exe',
        PlatformType.linux: '/usr/bin/bluemail',
      }, true);

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(BlueMail.open(), draft, allowDesktopArguments);
}
