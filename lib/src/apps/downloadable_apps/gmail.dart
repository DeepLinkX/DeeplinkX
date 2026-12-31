import 'package:deeplink_x/src/src.dart';

/// Launches Gmail on Android and iOS. See the provider guide for platform setup.
class Gmail extends _GmailTarget implements MailApp {
  /// Creates the app descriptor.
  Gmail();

  /// Opens the app without starting a draft.
  factory Gmail.open() => Gmail();

  /// Prepares a draft in the chosen app. Browser fallback requires explicit consent.
  ///
  /// Enabling [allowWebFallback] can put recipients and message text in
  /// browser history. The caller's launch policy must also allow web routes.
  static GmailComposeAction compose({required MailDraft draft, bool allowWebFallback = false}) =>
      allowWebFallback ? _GmailWebDraft(draft) : GmailComposeAction._(draft);
}

abstract class _GmailTarget extends App implements DownloadableApp, CatalogProvider {
  @override
  String get providerId => 'gmail';
  @override
  List<StoreOpenAppPageAction> get storeActions => [
    PlayStore.openAppPage(packageName: 'com.google.android.gm'),
    IOSAppStore.openAppPage(appId: '422689480', appName: 'gmail-email-by-google'),
  ];
  @override
  String get androidPackageName => 'com.google.android.gm';
  @override
  String? get macosBundleIdentifier => null;
  @override
  String get customScheme => 'googlegmail';
  @override
  List<PlatformType> get supportedPlatforms => [PlatformType.android, PlatformType.ios];
  @override
  Uri get website => Uri.parse('https://mail.google.com/');
}

/// Compose email with Gmail.
final class GmailComposeAction extends _GmailTarget implements IntentAppLinkAction, MailComposeAction {
  GmailComposeAction._(this.draft);

  /// The message to pass to the selected client.
  @override
  final MailDraft draft;

  @override
  AndroidIntentOption get androidIntentOptions => AndroidIntentOption(
    package: 'com.google.android.gm',
    action: 'android.intent.action.SENDTO',
    data: draft.toUri().toString(),
  );

  @override
  List<PlatformType> get supportedPlatforms => [PlatformType.android, if (appLink != null) PlatformType.ios];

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
    return Uri.parse(query.isEmpty ? 'googlegmail:///co' : 'googlegmail:///co?$query');
  }
}

final class _GmailWebDraft extends GmailComposeAction implements Fallbackable {
  _GmailWebDraft(super.draft) : super._();

  @override
  Uri get fallbackLink => Uri.https('mail.google.com', '/mail/', {
    'view': 'cm',
    'fs': '1',
    if (draft.to.isNotEmpty) 'to': draft.to.join(','),
    if (draft.cc.isNotEmpty) 'cc': draft.cc.join(','),
    if (draft.bcc.isNotEmpty) 'bcc': draft.bcc.join(','),
    'su': ?draft.subject,
    'body': ?draft.body,
  });
}
