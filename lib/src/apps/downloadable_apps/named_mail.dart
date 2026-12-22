import 'package:deeplink_x/src/src.dart';

/// Named mail targets with bounded, edition-specific installation checks.
sealed class NamedMailClient extends App implements MailApp, CatalogProvider {
  NamedMailClient(
    this.providerId,
    this.androidPackageName,
    String site,
    this.customScheme,
    this._appleId,
    this.desktopTargets,
    this.associated,
  ) : website = Uri.parse(site);
  @override
  final String providerId;
  @override
  final String? androidPackageName;
  @override
  final String? customScheme;
  @override
  final Uri website;
  final String? _appleId;

  /// Fixed system installation locations. No executable comes from a link.
  final Map<PlatformType, String> desktopTargets;

  /// Whether iOS may try an associated link without opening a browser.
  final bool associated;
  @override
  String? get macosBundleIdentifier => providerId == 'apple_mail' ? 'com.apple.mail' : null;
  @override
  List<PlatformType> get supportedPlatforms => [
    if (androidPackageName != null) PlatformType.android,
    if (customScheme != null || associated) PlatformType.ios,
    ...desktopTargets.keys,
  ];
  @override
  List<StoreOpenAppPageAction> get storeActions => [
    if (androidPackageName != null) PlayStore.openAppPage(packageName: androidPackageName!),
    if (_appleId != null) IOSAppStore.openAppPage(appId: _appleId, appName: providerId.replaceAll('_', '-')),
  ];
}

/// A draft for exactly one client. There is no default handler or browser retry.
final class NamedMailCompose extends App implements IntentAppLinkAction, CatalogProvider {
  NamedMailCompose._(this.client, this.draft, this.allowDesktopArguments);

  /// Fixed recipient application.
  final NamedMailClient client;

  /// Plain text fields. Do not log the URI.
  final MailDraft draft;

  /// Desktop launch arguments can be visible to local process monitors.
  final bool allowDesktopArguments;
  @override
  String get providerId => client.providerId;
  @override
  String? get androidPackageName => client.androidPackageName;
  @override
  String? get customScheme => client.customScheme;
  @override
  String? get macosBundleIdentifier => client.macosBundleIdentifier;
  @override
  Uri get website => client.website;
  @override
  List<PlatformType> get supportedPlatforms => [
    if (androidPackageName != null) PlatformType.android,
    if (appLink != null) PlatformType.ios,
    if (allowDesktopArguments && draft.to.length <= 1 && draft.cc.isEmpty && draft.bcc.isEmpty)
      ...client.desktopTargets.keys,
  ];
  @override
  AndroidIntentOption get androidIntentOptions => AndroidIntentOption(
    action: 'android.intent.action.SENDTO',
    package: androidPackageName,
    data: draft.toUri().toString(),
  );
  @override
  Uri? get appLink {
    if (client is! Airmail || draft.to.length > 1 || draft.cc.length > 1 || draft.bcc.length > 1) {
      return null;
    }
    final fields = <String, String>{
      if (draft.to.isNotEmpty) 'to': draft.to.single,
      if (draft.cc.isNotEmpty) 'cc': draft.cc.single,
      if (draft.bcc.isNotEmpty) 'bcc': draft.bcc.single,
      'subject': ?draft.subject,
      'plainBody': ?draft.body,
    };
    final query = fields.entries.map((e) => '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}').join('&');
    return Uri.parse(query.isEmpty ? 'airmail://compose' : 'airmail://compose?$query');
  }
}

/// Opens AppleMail by its platform-specific identity.
final class AppleMail extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  AppleMail.open()
    : super('apple_mail', null, 'https://www.icloud.com/mail/', 'message', '1108187098', const <PlatformType, String>{
        PlatformType.macos: '/System/Applications/Mail.app',
      }, false);

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(AppleMail.open(), draft, allowDesktopArguments);
}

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

/// Opens Airmail by its platform-specific identity.
final class Airmail extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  Airmail.open()
    : super('airmail', null, 'https://airmailapp.com/', 'airmail', '993160329', const <PlatformType, String>{
        PlatformType.macos: '/Applications/Airmail.app',
      }, false);

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(Airmail.open(), draft, allowDesktopArguments);
}
