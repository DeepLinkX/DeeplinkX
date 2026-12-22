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

/// Opens BlueMail by its platform-specific identity.
final class BlueMail extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  BlueMail.open()
    : super('blue_mail', 'me.bluemail.mail', 'https://bluemail.me/', null, '1063729305', const <PlatformType, String>{
        PlatformType.macos: '/Applications/BlueMail.app',
        PlatformType.windows: 'C:/Program Files/BlueMail/BlueMail.exe',
        PlatformType.linux: '/usr/bin/bluemail',
      }, true);

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(BlueMail.open(), draft, allowDesktopArguments);
}

/// Opens CanaryMail by its platform-specific identity.
final class CanaryMail extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  CanaryMail.open()
    : super('canary_mail', 'io.canarymail.android', 'https://canarymail.io/', null, null, const <PlatformType, String>{
        PlatformType.macos: '/Applications/Canary Mail.app',
        PlatformType.windows: 'C:/Program Files/Canary Mail/Canary Mail.exe',
      }, true);

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(CanaryMail.open(), draft, allowDesktopArguments);
}

/// Opens EdisonMail by its platform-specific identity.
final class EdisonMail extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  EdisonMail.open()
    : super(
        'edison_mail',
        'com.easilydo.mail',
        'https://www.edisonmail.com/',
        null,
        '922793622',
        const <PlatformType, String>{PlatformType.macos: '/Applications/Edison Mail.app'},
        true,
      );

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(EdisonMail.open(), draft, allowDesktopArguments);
}

/// Opens NineMail by its platform-specific identity.
final class NineMail extends NamedMailClient {
  /// Opens the requested client without passing any mail content.
  NineMail.open()
    : super(
        'nine_mail',
        'com.ninefolders.hd3',
        'https://www.9folders.com/',
        null,
        null,
        const <PlatformType, String>{},
        false,
      );

  /// Prepares a native draft. Unsupported hosts have no eligible route.
  static NamedMailCompose compose({required MailDraft draft, bool allowDesktopArguments = false}) =>
      NamedMailCompose._(NineMail.open(), draft, allowDesktopArguments);
}
