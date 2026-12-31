part of 'named_mail.dart';

/// Opens Evolution by its platform-specific identity.
final class Evolution extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  Evolution.open()
    : super('evolution', null, 'https://wiki.gnome.org/Apps/Evolution', null, null, const <PlatformType, String>{
        PlatformType.linux: '/usr/bin/evolution',
      }, false);

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(Evolution.open(), draft, allowDesktopArguments);
}
