part of 'named_mail.dart';

/// Opens SpikeMail by its platform-specific identity.
final class SpikeMail extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  SpikeMail.open()
    : super(
        'spike_mail',
        'com.pingapp.app',
        'https://www.spikenow.com/',
        null,
        '707452888',
        const <PlatformType, String>{
          PlatformType.macos: '/Applications/Spike.app',
          PlatformType.windows: 'C:/Program Files/Spike/Spike.exe',
        },
        true,
      );

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(SpikeMail.open(), draft, allowDesktopArguments);
}
