import 'package:deeplink_x/src/src.dart';

/// Launches Microsoft Outlook on Android.
class Outlook extends App implements MailApp, CatalogProvider {
  /// Creates the app descriptor.
  Outlook();

  /// Opens the app without starting a draft.
  factory Outlook.open() => Outlook();

  /// Compose email in Microsoft Outlook.
  static OutlookComposeAction compose({required MailDraft draft}) => OutlookComposeAction._(
    AndroidIntentOption(
      package: 'com.microsoft.office.outlook',
      action: 'android.intent.action.SENDTO',
      data: draft.toUri().toString(),
    ),
  );

  @override
  String get providerId => 'outlook';
  @override
  List<StoreOpenAppPageAction> get storeActions => [
    PlayStore.openAppPage(packageName: 'com.microsoft.office.outlook'),
  ];
  @override
  String get androidPackageName => 'com.microsoft.office.outlook';
  @override
  String? get macosBundleIdentifier => null;
  @override
  String? get customScheme => null;
  @override
  List<PlatformType> get supportedPlatforms => [PlatformType.android];
  @override
  Uri get website => Uri.parse('https://outlook.live.com/');
}

/// Compose email with Microsoft Outlook.
final class OutlookComposeAction extends Outlook implements IntentAppLinkAction {
  OutlookComposeAction._(this.androidIntentOptions);
  @override
  final AndroidIntentOption androidIntentOptions;
  @override
  Uri? get appLink => null;
}
