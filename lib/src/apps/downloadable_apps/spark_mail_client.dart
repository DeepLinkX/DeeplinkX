part of 'named_mail.dart';

/// Opens Spark by its platform-specific identity.
final class Spark extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  Spark.open()
    : super(
        'spark',
        'com.readdle.spark',
        'https://sparkmailapp.com/',
        'readdle-spark',
        '997102246',
        const <PlatformType, String>{
          PlatformType.macos: '/Applications/Spark.app',
          PlatformType.windows: 'C:/Program Files/Readdle/Spark/Spark.exe',
        },
        false,
      );

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(Spark.open(), draft, allowDesktopArguments);
}
