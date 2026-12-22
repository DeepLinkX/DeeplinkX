import 'package:deeplink_x/src/src.dart';

/// Launches WhatsApp Business on Android and iOS. Check the provider guide for experimental links.
class WhatsAppBusiness extends App implements DownloadableApp, CatalogProvider {
  /// Creates the app descriptor.
  WhatsAppBusiness();

  /// Opens the app without starting a draft.
  factory WhatsAppBusiness.open() => WhatsAppBusiness();

  /// Chat with an international number in WhatsApp Business.
  static WhatsAppBusinessChatInternationalAction chatInternational({required String phoneNumber, String? message}) {
    final digits = phoneNumber.trim().replaceAll(RegExp('[ ()-]'), '').replaceFirst(RegExp(r'^\+'), '');
    if (!RegExp(r'^[1-9][0-9]{0,14}$').hasMatch(digits)) {
      throw ArgumentError('Expected an international phone number.');
    }
    return WhatsAppBusinessChatInternationalAction._(
      AndroidIntentOption(
        package: 'com.whatsapp.w4b',
        action: 'android.intent.action.VIEW',
        data: Uri.https('wa.me', '/$digits', {'text': ?message}).toString(),
      ),
      Uri(scheme: 'whatsapp-smb', host: 'send', queryParameters: {'phone': digits, 'text': ?message}),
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

/// Chat with an international number with WhatsApp Business.
final class WhatsAppBusinessChatInternationalAction extends WhatsAppBusiness implements IntentAppLinkAction {
  WhatsAppBusinessChatInternationalAction._(this.androidIntentOptions, this.appLink);
  @override
  final AndroidIntentOption androidIntentOptions;
  @override
  final Uri appLink;
}
