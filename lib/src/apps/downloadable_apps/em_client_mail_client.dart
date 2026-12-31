part of 'named_mail.dart';

/// Opens EmClient by its platform-specific identity.
final class EmClient extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  EmClient.open()
    : super(
        'em_client',
        'com.emclient.mailclient',
        'https://www.emclient.com/',
        null,
        '1561166404',
        const <PlatformType, String>{
          PlatformType.macos: '/Applications/eM Client.app',
          PlatformType.windows: 'C:/Program Files/eM Client/MailClient.exe',
        },
        true,
      );

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(EmClient.open(), draft, allowDesktopArguments);
}
