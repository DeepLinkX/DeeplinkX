part of 'named_mail.dart';

/// Opens K9Mail by its platform-specific identity.
final class K9Mail extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  K9Mail.open()
    : super('k9_mail', 'com.fsck.k9', 'https://k9mail.app/', null, null, const <PlatformType, String>{}, false);

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(K9Mail.open(), draft, allowDesktopArguments);
}
