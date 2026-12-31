part of 'named_mail.dart';

/// Opens GmxMail by its platform-specific identity.
final class GmxMail extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  GmxMail.open()
    : super(
        'gmx_mail',
        'de.gmx.mobile.android.mail',
        'https://www.gmx.com/',
        null,
        '417352269',
        const <PlatformType, String>{},
        true,
      );

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(GmxMail.open(), draft, allowDesktopArguments);
}
