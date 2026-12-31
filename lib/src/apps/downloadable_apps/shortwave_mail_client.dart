part of 'named_mail.dart';

/// Opens Shortwave by its platform-specific identity.
final class Shortwave extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  Shortwave.open()
    : super(
        'shortwave',
        'com.shortwave.android',
        'https://app.shortwave.com/',
        null,
        '1559784681',
        const <PlatformType, String>{PlatformType.macos: '/Applications/Shortwave.app'},
        true,
      );

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(Shortwave.open(), draft, allowDesktopArguments);
}
