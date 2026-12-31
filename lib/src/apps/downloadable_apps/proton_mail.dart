import 'package:deeplink_x/src/src.dart';

/// Launches Proton Mail on Android, iOS, macOS, Windows and Linux. See the provider guide for platform setup.
class ProtonMail extends App implements DesktopMailApp, CatalogProvider {
  /// Creates the app descriptor.
  ProtonMail();

  /// Opens the app without starting a draft.
  factory ProtonMail.open() => ProtonMail();

  /// Prepares a draft in the chosen app. Browser fallback requires explicit consent.
  ///
  /// Enabling [allowWebFallback] can put recipients and message text in
  /// browser history. The caller's launch policy must also allow web routes.
  static ProtonMailComposeAction compose({required MailDraft draft, bool allowWebFallback = false}) =>
      allowWebFallback ? _ProtonMailWebDraft(draft) : ProtonMailComposeAction._(draft);

  @override
  String get providerId => 'proton_mail';
  @override
  List<StoreOpenAppPageAction> get storeActions => [
    PlayStore.openAppPage(packageName: 'ch.protonmail.android'),
    IOSAppStore.openAppPage(appId: '979659905', appName: 'encrypted-email-proton-mail'),
  ];
  @override
  String get androidPackageName => 'ch.protonmail.android';
  @override
  String get macosBundleIdentifier => 'ch.protonmail.desktop';

  @override
  String? desktopTarget(PlatformType platform) => switch (platform) {
    PlatformType.macos => macosBundleIdentifier,
    PlatformType.windows => providerId,
    PlatformType.linux => 'proton-mail.desktop',
    _ => null,
  };

  @override
  String get customScheme => 'protonmail';
  @override
  List<PlatformType> get supportedPlatforms => [
    PlatformType.android,
    PlatformType.ios,
    PlatformType.macos,
    PlatformType.windows,
    PlatformType.linux,
  ];
  @override
  Uri get website => Uri.parse('https://mail.proton.me/');
}

/// Compose email with Proton Mail.
final class ProtonMailComposeAction extends ProtonMail
    implements IntentAppLinkAction, DesktopMailComposeAction, MailComposeAction {
  ProtonMailComposeAction._(this.draft);

  /// The message to pass to the selected client.
  @override
  final MailDraft draft;

  @override
  AndroidIntentOption get androidIntentOptions => AndroidIntentOption(
    package: 'ch.protonmail.android',
    action: 'android.intent.action.SENDTO',
    data: draft.toUri().toString(),
  );

  @override
  List<PlatformType> get supportedPlatforms => [
    PlatformType.android,
    if (appLink != null) PlatformType.ios,
    PlatformType.macos,
    PlatformType.windows,
    PlatformType.linux,
  ];

  @override
  Uri? get appLink {
    if (draft.to.isNotEmpty ||
        draft.cc.isNotEmpty ||
        draft.bcc.isNotEmpty ||
        (draft.subject?.isNotEmpty ?? false) ||
        (draft.body?.isNotEmpty ?? false)) {
      return null;
    }
    return Uri.parse('protonmail://composer');
  }
}

final class _ProtonMailWebDraft extends ProtonMailComposeAction implements Fallbackable {
  _ProtonMailWebDraft(super.draft) : super._();

  @override
  Uri get fallbackLink => Uri.https(
    'mail.proton.me',
    '/inbox/',
  ).replace(fragment: 'mailto=${Uri.encodeComponent(draft.toUri().toString())}');
}
