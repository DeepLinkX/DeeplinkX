part of 'named_mail.dart';

/// Opens FairEmail by its platform-specific identity.
final class FairEmail extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  FairEmail.open()
    : super(
        'fair_email',
        'eu.faircode.email',
        'https://email.faircode.eu/',
        null,
        null,
        const <PlatformType, String>{},
        false,
      );

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(FairEmail.open(), draft, allowDesktopArguments);
}
