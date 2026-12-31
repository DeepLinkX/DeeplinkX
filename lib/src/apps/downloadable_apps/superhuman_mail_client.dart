part of 'named_mail.dart';

/// Opens Superhuman by its platform-specific identity.
final class Superhuman extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  Superhuman.open()
    : super(
        'superhuman',
        'com.superhuman.mail',
        'https://mail.superhuman.com/',
        null,
        '1120837655',
        const <PlatformType, String>{
          PlatformType.macos: '/Applications/Superhuman.app',
          PlatformType.windows: 'C:/Program Files/Superhuman/Superhuman.exe',
        },
        true,
      );

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(Superhuman.open(), draft, allowDesktopArguments);
}
