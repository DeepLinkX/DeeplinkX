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
  Uri? get appLink => null;
}

/// Opens TutaMail by its platform-specific identity.
final class TutaMail extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  TutaMail.open()
    : super('tuta_mail', 'de.tutao.tutanota', 'https://app.tuta.com/', null, null, const <PlatformType, String>{
        PlatformType.macos: '/Applications/Tuta Mail.app',
        PlatformType.windows: 'C:/Program Files/Tuta Mail/Tuta Mail.exe',
        PlatformType.linux: '/usr/bin/tutanota-desktop',
      }, true);

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(TutaMail.open(), draft, allowDesktopArguments);
}

/// Opens ZohoMail by its platform-specific identity.
final class ZohoMail extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  ZohoMail.open()
    : super('zoho_mail', 'com.zoho.mail', 'https://mail.zoho.com/', null, null, const <PlatformType, String>{
        PlatformType.macos: '/Applications/Zoho Mail - Desktop.app',
        PlatformType.windows: 'C:/Program Files/Zoho Mail - Desktop/Zoho Mail - Desktop.exe',
        PlatformType.linux: '/usr/bin/zoho-mail-desktop',
      }, true);

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(ZohoMail.open(), draft, allowDesktopArguments);
}

/// Opens YandexMail by its platform-specific identity.
final class YandexMail extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  YandexMail.open()
    : super(
        'yandex_mail',
        'ru.yandex.mail',
        'https://mail.yandex.ru/',
        null,
        null,
        const <PlatformType, String>{},
        true,
      );

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(YandexMail.open(), draft, allowDesktopArguments);
}

/// Opens GmxMail by its platform-specific identity.
final class GmxMail extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  GmxMail.open()
    : super(
        'gmx_mail',
        'de.gmx.mobile.android.mail',
        'https://www.gmx.com/',
        null,
        '417352269',
        const <PlatformType, String>{},
        true,
      );

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(GmxMail.open(), draft, allowDesktopArguments);
}

/// Opens WebDeMail by its platform-specific identity.
final class WebDeMail extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  WebDeMail.open()
    : super(
        'web_de_mail',
        'de.web.mobile.android.mail',
        'https://web.de/',
        null,
        null,
        const <PlatformType, String>{},
        true,
      );

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(WebDeMail.open(), draft, allowDesktopArguments);
}
