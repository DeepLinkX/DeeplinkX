import 'package:deeplink_x/src/src.dart';

/// Launches WhatsApp Business on Android and iOS. Check the provider guide for experimental links.
class WhatsAppBusiness extends App implements DownloadableApp, CatalogProvider {
  /// Creates the app descriptor.
  WhatsAppBusiness();

  /// Opens the app without starting a draft.
  factory WhatsAppBusiness.open() => WhatsAppBusiness();

  /// Share text in WhatsApp Business.
  static WhatsAppBusinessShareTextAction shareText({required String text}) {
    if (text.trim().isEmpty) {
      throw ArgumentError('Enter text to share.');
    }
    return WhatsAppBusinessShareTextAction._(
      AndroidIntentOption(
        package: 'com.whatsapp.w4b',
        action: 'android.intent.action.SEND',
        type: 'text/plain',
        arguments: {'android.intent.extra.TEXT': text},
      ),
      Uri(scheme: 'whatsapp-smb', host: 'send', queryParameters: {'text': text}),
    );
  }

  @override
  String get providerId => 'whatsapp_business';
  @override
  List<StoreOpenAppPageAction> get storeActions => [
    PlayStore.openAppPage(packageName: 'com.whatsapp.w4b'),
    IOSAppStore.openAppPage(appId: '1386412985', appName: 'whatsapp-business'),
  ];
  @override
  String get androidPackageName => 'com.whatsapp.w4b';
  @override
  String? get macosBundleIdentifier => null;
  @override
  String get customScheme => 'whatsapp-smb';
  @override
  List<PlatformType> get supportedPlatforms => [PlatformType.android, PlatformType.ios];
  @override
  Uri get website => Uri.parse('https://www.whatsapp.com/business/');
}

/// Share text with WhatsApp Business.
final class WhatsAppBusinessShareTextAction extends WhatsAppBusiness implements IntentAppLinkAction, ShareAction {
  WhatsAppBusinessShareTextAction._(this.androidIntentOptions, this.appLink);
  @override
  final AndroidIntentOption androidIntentOptions;
  @override
  final Uri appLink;
}
