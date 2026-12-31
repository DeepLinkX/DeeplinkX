part of 'named_mail.dart';

/// Opens SamsungEmail by its platform-specific identity.
final class SamsungEmail extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  SamsungEmail.open()
    : super(
        'samsung_email',
        'com.samsung.android.email.provider',
        'https://www.samsung.com/',
        null,
        null,
        const <PlatformType, String>{},
        false,
      );

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(SamsungEmail.open(), draft, allowDesktopArguments);
}
