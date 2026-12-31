import 'package:deeplink_x/src/src.dart';

/// Launches Microsoft Outlook on Android, iOS, macOS and Windows. See the provider guide for platform setup.
class Outlook extends App implements DesktopMailApp, CatalogProvider {
  /// Creates the app descriptor.
  Outlook();

  /// Opens the app without starting a draft.
  factory Outlook.open() => Outlook();

  /// Prepares a draft in the chosen app. Browser fallback requires explicit consent.
  ///
  /// Enabling [allowWebFallback] can put recipients and message text in
  /// browser history. The caller's launch policy must also allow web routes.
  static OutlookComposeAction compose({required MailDraft draft, bool allowWebFallback = false}) =>
      allowWebFallback ? _OutlookWebDraft(draft) : OutlookComposeAction._(draft);

  @override
  String get providerId => 'outlook';
  @override
  List<StoreOpenAppPageAction> get storeActions => [
    PlayStore.openAppPage(packageName: 'com.microsoft.office.outlook'),
    IOSAppStore.openAppPage(appId: '951937596', appName: 'microsoft-outlook'),
    MacAppStore.openAppPage(appId: '985367838', appName: 'microsoft-outlook'),
    MicrosoftStore.openAppPage(productId: '9NRX63209R7B'),
  ];
  @override
  String get androidPackageName => 'com.microsoft.office.outlook';
  @override
  String get macosBundleIdentifier => 'com.microsoft.Outlook';

  @override
  String? desktopTarget(PlatformType platform) => switch (platform) {
    PlatformType.macos => macosBundleIdentifier,
    PlatformType.windows => providerId,

    _ => null,
  };

  @override
  String get customScheme => 'ms-outlook';
  @override
  List<PlatformType> get supportedPlatforms => [
    PlatformType.android,
    PlatformType.ios,
    PlatformType.macos,
    PlatformType.windows,
  ];
  @override
  Uri get website => Uri.parse('https://outlook.live.com/');
}

/// Compose email with Microsoft Outlook.
final class OutlookComposeAction extends Outlook
    implements IntentAppLinkAction, DesktopMailComposeAction, MailComposeAction {
  OutlookComposeAction._(this.draft);

  /// The message to pass to the selected client.
  @override
  final MailDraft draft;

  @override
  AndroidIntentOption get androidIntentOptions => AndroidIntentOption(
    package: 'com.microsoft.office.outlook',
    action: 'android.intent.action.SENDTO',
    data: draft.toUri().toString(),
  );

  @override
  List<PlatformType> get supportedPlatforms => [
    PlatformType.android,
    if (appLink != null) PlatformType.ios,
    PlatformType.macos,
    PlatformType.windows,
  ];

  @override
  Uri? get appLink {
    if (draft.to.length > 1 || draft.cc.isNotEmpty || draft.bcc.isNotEmpty) {
      return null;
    }
    final params = <String, String>{
      if (draft.to.isNotEmpty) 'to': draft.to.single,
      'subject': ?draft.subject,
      'body': ?draft.body,
    };
    final query = params.entries.map((e) => '${e.key}=${Uri.encodeComponent(e.value)}').join('&');
    return Uri.parse(query.isEmpty ? 'ms-outlook://emails/new' : 'ms-outlook://emails/new?$query');
  }
}

final class _OutlookWebDraft extends OutlookComposeAction implements Fallbackable {
  _OutlookWebDraft(super.draft) : super._();

  @override
  Uri get fallbackLink => Uri.https('outlook.office.com', '/mail/deeplink/compose', {
    if (draft.to.isNotEmpty) 'to': draft.to.join(','),
    if (draft.cc.isNotEmpty) 'cc': draft.cc.join(','),
    if (draft.bcc.isNotEmpty) 'bcc': draft.bcc.join(','),
    'subject': ?draft.subject,
    'body': ?draft.body,
  });
}
