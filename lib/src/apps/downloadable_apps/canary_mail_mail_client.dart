part of 'named_mail.dart';

/// Opens CanaryMail by its platform-specific identity.
final class CanaryMail extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  CanaryMail.open()
    : super(
        'canary_mail',
        'io.canarymail.android',
        'https://canarymail.io/',
        null,
        '1155470386',
        const <PlatformType, String>{
          PlatformType.macos: '/Applications/Canary Mail.app',
          PlatformType.windows: 'C:/Program Files/Canary Mail/Canary Mail.exe',
        },
        true,
      );

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(CanaryMail.open(), draft, allowDesktopArguments);
}
