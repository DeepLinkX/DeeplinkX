part of 'named_mail.dart';

/// Opens HeyMail by its platform-specific identity.
final class HeyMail extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  HeyMail.open()
    : super('hey_mail', 'com.basecamp.hey', 'https://app.hey.com/', null, '1506603805', const <PlatformType, String>{
        PlatformType.macos: '/Applications/HEY.app',
        PlatformType.windows: 'C:/Program Files/HEY/HEY.exe',
        PlatformType.linux: '/usr/bin/hey',
      }, true);

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(HeyMail.open(), draft, allowDesktopArguments);
}
