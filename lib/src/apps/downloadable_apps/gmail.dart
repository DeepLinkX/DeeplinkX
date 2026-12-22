import 'package:deeplink_x/src/src.dart';

/// Launches Gmail on Android.
class Gmail extends App implements MailApp, CatalogProvider {
  /// Creates the app descriptor.
  Gmail();

  /// Opens the app without starting a draft.
  factory Gmail.open() => Gmail();

  /// Compose email in Gmail.
  static GmailComposeAction compose({required MailDraft draft}) => GmailComposeAction._(
    AndroidIntentOption(
      package: 'com.google.android.gm',
      action: 'android.intent.action.SENDTO',
      data: draft.toUri().toString(),
    ),
  );

  @override
  String get providerId => 'gmail';
  @override
  List<StoreOpenAppPageAction> get storeActions => [
    PlayStore.openAppPage(packageName: 'com.google.android.gm'),
  ];
  @override
  String get androidPackageName => 'com.google.android.gm';
  @override
  String? get macosBundleIdentifier => null;
  @override
  String? get customScheme => null;
  @override
  List<PlatformType> get supportedPlatforms => [PlatformType.android];
  @override
  Uri get website => Uri.parse('https://mail.google.com/');
}

/// Compose email with Gmail.
final class GmailComposeAction extends Gmail implements IntentAppLinkAction {
  GmailComposeAction._(this.androidIntentOptions);
  @override
  final AndroidIntentOption androidIntentOptions;
  @override
  Uri? get appLink => null;
}
