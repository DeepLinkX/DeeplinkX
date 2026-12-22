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

/// Opens Thunderbird by its platform-specific identity.
final class Thunderbird extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  Thunderbird.open()
    : super(
        'thunderbird',
        'net.thunderbird.android',
        'https://www.thunderbird.net/',
        null,
        null,
        const <PlatformType, String>{
          PlatformType.macos: '/Applications/Thunderbird.app',
          PlatformType.windows: 'C:/Program Files/Mozilla Thunderbird/thunderbird.exe',
          PlatformType.linux: '/usr/bin/thunderbird',
        },
        false,
      );

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(Thunderbird.open(), draft, allowDesktopArguments);
}

/// Opens Betterbird by its platform-specific identity.
final class Betterbird extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  Betterbird.open()
    : super('betterbird', null, 'https://www.betterbird.eu/', null, null, const <PlatformType, String>{
        PlatformType.macos: '/Applications/Betterbird.app',
        PlatformType.windows: 'C:/Program Files/Betterbird/betterbird.exe',
        PlatformType.linux: '/usr/bin/betterbird',
      }, false);

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(Betterbird.open(), draft, allowDesktopArguments);
}

/// Opens Mailspring by its platform-specific identity.
final class Mailspring extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  Mailspring.open()
    : super('mailspring', null, 'https://www.getmailspring.com/', null, null, const <PlatformType, String>{
        PlatformType.macos: '/Applications/Mailspring.app',
        PlatformType.windows: 'C:/Program Files/Mailspring/mailspring.exe',
        PlatformType.linux: '/usr/bin/mailspring',
      }, false);

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(Mailspring.open(), draft, allowDesktopArguments);
}
