part of 'named_mail.dart';

/// Opens Geary by its platform-specific identity.
final class Geary extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  Geary.open()
    : super('geary', null, 'https://wiki.gnome.org/Apps/Geary', null, null, const <PlatformType, String>{
        PlatformType.linux: '/usr/bin/geary',
      }, false);

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(Geary.open(), draft, allowDesktopArguments);
}
