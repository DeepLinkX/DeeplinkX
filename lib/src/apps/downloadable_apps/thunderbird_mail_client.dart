part of 'named_mail.dart';

/// Opens Thunderbird by its platform-specific identity.
final class Thunderbird extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  Thunderbird.open()
    : super(
        'thunderbird',
        'net.thunderbird.android',
        'https://www.thunderbird.net/',
        null,
        null,
        const <PlatformType, String>{
          PlatformType.macos: '/Applications/Thunderbird.app',
          PlatformType.windows: 'C:/Program Files/Mozilla Thunderbird/thunderbird.exe',
          PlatformType.linux: '/usr/bin/thunderbird',
        },
        false,
      );

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(Thunderbird.open(), draft, allowDesktopArguments);
}
