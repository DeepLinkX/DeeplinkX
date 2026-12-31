part of 'named_mail.dart';

/// Opens KMail by its platform-specific identity.
final class KMail extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  KMail.open()
    : super('kmail', null, 'https://apps.kde.org/kmail2/', null, null, const <PlatformType, String>{
        PlatformType.linux: '/usr/bin/kmail',
      }, false);

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(KMail.open(), draft, allowDesktopArguments);
}
