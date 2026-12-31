part of 'named_mail.dart';

/// Opens Betterbird by its platform-specific identity.
final class Betterbird extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  Betterbird.open()
    : super('betterbird', null, 'https://www.betterbird.eu/', null, null, const <PlatformType, String>{
        PlatformType.macos: '/Applications/Betterbird.app',
        PlatformType.windows: 'C:/Program Files/Betterbird/betterbird.exe',
        PlatformType.linux: '/usr/bin/betterbird',
      }, false);

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(Betterbird.open(), draft, allowDesktopArguments);
}
