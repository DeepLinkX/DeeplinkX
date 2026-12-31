import 'package:deeplink_x/src/src.dart';
import 'package:deeplink_x/src/utils/international_number.dart';

/// Launches WhatsApp Business on Android and iOS. See the provider guide for platform setup.
class WhatsAppBusiness extends App implements DownloadableApp, CatalogProvider {
  /// Creates the app descriptor.
  WhatsAppBusiness();

  /// Opens the app without starting a draft.
  factory WhatsAppBusiness.open() => WhatsAppBusiness();

  /// Chat with an international number in WhatsApp Business.
  static WhatsAppBusinessChatInternationalAction chatInternational({required String phoneNumber, String? message}) {
    final digits = normalizeInternationalNumber(phoneNumber);
    return WhatsAppBusinessChatInternationalAction._(
      AndroidIntentOption(
        package: 'com.whatsapp.w4b',
        action: 'android.intent.action.VIEW',
        data: Uri.https('wa.me', '/$digits', {'text': ?message}).toString(),
      ),
      Uri(scheme: 'whatsapp-smb', host: 'send', queryParameters: {'phone': digits, 'text': ?message}),
    );
  }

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

/// Chat with an international number with WhatsApp Business.
final class WhatsAppBusinessChatInternationalAction extends WhatsAppBusiness implements IntentAppLinkAction {
  WhatsAppBusinessChatInternationalAction._(this.androidIntentOptions, this.appLink);
  @override
  final AndroidIntentOption androidIntentOptions;
  @override
  final Uri appLink;
}

/// Share text with WhatsApp Business.
final class WhatsAppBusinessShareTextAction extends WhatsAppBusiness implements IntentAppLinkAction, ShareAction {
  WhatsAppBusinessShareTextAction._(this.androidIntentOptions, this.appLink);
  @override
  final AndroidIntentOption androidIntentOptions;
  @override
  final Uri appLink;
}
