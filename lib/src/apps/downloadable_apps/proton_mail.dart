import 'package:deeplink_x/src/src.dart';

/// Launches Proton Mail on Android.
class ProtonMail extends App implements MailApp, CatalogProvider {
  /// Creates the app descriptor.
  ProtonMail();

  /// Opens the app without starting a draft.
  factory ProtonMail.open() => ProtonMail();

  /// Compose email in Proton Mail.
  static ProtonMailComposeAction compose({required MailDraft draft}) => ProtonMailComposeAction._(
    AndroidIntentOption(
      package: 'ch.protonmail.android',
      action: 'android.intent.action.SENDTO',
      data: draft.toUri().toString(),
    ),
  );

  @override
  String get providerId => 'proton_mail';
  @override
  List<StoreOpenAppPageAction> get storeActions => [
    PlayStore.openAppPage(packageName: 'ch.protonmail.android'),
  ];
  @override
  String get androidPackageName => 'ch.protonmail.android';
  @override
  String? get macosBundleIdentifier => null;
  @override
  String? get customScheme => null;
  @override
  List<PlatformType> get supportedPlatforms => [PlatformType.android];
  @override
  Uri get website => Uri.parse('https://mail.proton.me/');
}

/// Compose email with Proton Mail.
final class ProtonMailComposeAction extends ProtonMail implements IntentAppLinkAction {
  ProtonMailComposeAction._(this.androidIntentOptions);
  @override
  final AndroidIntentOption androidIntentOptions;
  @override
  Uri? get appLink => null;
}
