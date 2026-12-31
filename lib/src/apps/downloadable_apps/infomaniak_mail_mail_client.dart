part of 'named_mail.dart';

/// Opens InfomaniakMail by its platform-specific identity.
final class InfomaniakMail extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  InfomaniakMail.open()
    : super(
        'infomaniak_mail',
        'com.infomaniak.mail',
        'https://mail.infomaniak.com/',
        null,
        '1622596573',
        const <PlatformType, String>{},
        true,
      );

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(InfomaniakMail.open(), draft, allowDesktopArguments);
}
