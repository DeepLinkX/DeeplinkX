import 'package:deeplink_x/src/src.dart';

/// WhatsApp application.
///
/// This class implements the [DownloadableApp] interface to provide capabilities
/// for interacting with the WhatsApp app on various platforms.
///
/// iOS query scheme in `LSApplicationQueriesSchemes`: `whatsapp`.
/// Android visibility query: `<package android:name="com.whatsapp" />`.
///
/// ```dart
/// await DeeplinkX().launchApp(WhatsApp.open());
/// ```
///
/// [Provider guide](https://p-hatan.com/deeplink-x/apps/whatsapp/).
class WhatsApp extends App implements DownloadableApp, CatalogProvider {
  /// Creates a new [WhatsApp] instance.
  WhatsApp();

  /// Creates an action to open the WhatsApp app.
  ///
  /// Returns a [WhatsApp] instance that can be used to open the WhatsApp app.
  factory WhatsApp.open() => WhatsApp();

  @override
  String get providerId => 'whatsapp';

  /// A list of actions to open the WhatsApp app's page in various app stores.
  @override
  List<StoreOpenAppPageAction> get storeActions => [
    PlayStore.openAppPage(packageName: 'com.whatsapp'),
    IOSAppStore.openAppPage(
      appId: '310633997',
      appName: 'whatsapp-messenger',
    ),
    MicrosoftStore.openAppPage(productId: '9nksqgp7f2nh'),
    MacAppStore.openAppPage(
      appId: '310633997',
      appName: 'whatsapp-messenger',
    ),
  ];

  /// The Android package name for the WhatsApp app.
  @override
  String get androidPackageName => 'com.whatsapp';

  /// The custom URL scheme for the WhatsApp app.
  @override
  String get customScheme => 'whatsapp';

  /// The MacOS bundle identifier for the WhatsApp app.
  @override
  String? get macosBundleIdentifier => 'net.whatsapp.WhatsApp';

  /// The platforms that the WhatsApp app supports.
  @override
  List<PlatformType> get supportedPlatforms => [
    PlatformType.ios,
    PlatformType.android,
    PlatformType.windows,
    PlatformType.macos,
  ];

  /// The web URL for WhatsApp.
  @override
  Uri get website => Uri.parse('https://www.whatsapp.com');

  /// Creates an action to start a chat with a specific phone number in the WhatsApp app.
  ///
  /// Parameters:
  /// - [phoneNumber]: The phone number to chat with (including country code without '+') (e.g. '1234567890').
  /// - [message]: Optional pre-filled message to send (e.g. 'Hello, how are you?').
  ///
  /// Returns a [WhatsAppChatAction] instance that can be used to start a chat
  /// with the specified phone number in the WhatsApp app.
  static WhatsAppChatAction chat({
    required String phoneNumber,
    String? message,
  }) => WhatsAppChatAction(
    phoneNumber: phoneNumber,
    message: message,
  );

  /// Creates an action to start a chat with a WhatsApp username.
  ///
  /// Supply [username] without the leading `@`. It is used as supplied, without
  /// normalization or validation. [message] optionally prefills the chat composer.
  /// WhatsApp may prompt for the recipient's username key.
  static WhatsAppChatByUsernameAction chatByUsername({
    required String username,
    String? message,
  }) => WhatsAppChatByUsernameAction(
    username: username,
    message: message,
  );

  /// Creates an action to share text via the WhatsApp app.
  ///
  /// Parameters:
  /// - [text]: The text to share (e.g. 'Check out this link: https://example.com').
  ///
  /// Returns a [WhatsAppShareTextAction] instance that can be used to
  /// share text via the WhatsApp app.
  static WhatsAppShareTextAction shareText({
    required String text,
  }) => WhatsAppShareTextAction(
    text: text,
  );

  /// Chat with an international number.
  static WhatsAppChatAction chatInternational({required String phoneNumber, String? message}) {
    final number = phoneNumber.trim().replaceAll(RegExp('[ ()-]'), '').replaceFirst(RegExp(r'^\+'), '');
    if (!RegExp(r'^[1-9][0-9]{0,14}$').hasMatch(number)) {
      throw ArgumentError('Include the country code and use at most 15 digits.');
    }
    return chat(phoneNumber: number, message: message);
  }
}

/// An action to start a chat with a specific phone number in the WhatsApp app.
///
/// This class extends [WhatsApp] and implements multiple interfaces to provide
/// comprehensive functionality for starting chats with fallback support.
class WhatsAppChatAction extends WhatsApp implements AppLinkAppAction, Fallbackable {
  /// Creates a new [WhatsAppChatAction] instance.
  ///
  /// Parameters:
  /// - [phoneNumber]: The phone number to chat with (including country code without '+').
  /// - [message]: Optional pre-filled message to send.
  WhatsAppChatAction({
    required this.phoneNumber,
    required this.message,
  });

  /// The phone number to chat with (including country code without '+').
  final String phoneNumber;

  /// Optional pre-filled message to send.
  final String? message;

  /// The app link URL for starting a chat with the specified phone number in the WhatsApp app.
  @override
  Uri get appLink {
    final queryParameters = <String, String>{
      'phone': phoneNumber,
      'text': ?message,
    };
    return Uri(
      scheme: 'whatsapp',
      host: 'send',
      queryParameters: queryParameters,
    );
  }

  /// The fallback link to use when the WhatsApp app cannot be opened.
  ///
  /// This URL opens the WhatsApp click-to-chat web interface.
  @override
  Uri get fallbackLink {
    final queryParameters = <String, String>{
      'text': ?message,
    };
    return Uri(
      scheme: 'https',
      host: 'wa.me',
      path: phoneNumber,
      queryParameters: queryParameters.isNotEmpty ? queryParameters : null,
    );
  }
}

/// An action to start a chat with a WhatsApp username and optional message.
///
/// Uses a native app link with a click-to-chat web fallback, matching
/// [WhatsAppChatAction]. Username availability depends on WhatsApp's rollout.
class WhatsAppChatByUsernameAction extends WhatsApp implements AppLinkAppAction, Fallbackable {
  /// Creates an action for [username] with an optional prefilled [message].
  ///
  /// Supply [username] without the leading `@`. It is used as supplied, without
  /// normalization or validation.
  WhatsAppChatByUsernameAction({
    required this.username,
    required this.message,
  });

  /// The recipient's username without the leading `@`.
  final String username;

  /// The optional message to prefill in the chat composer.
  final String? message;

  /// The native app link for starting a chat with [username].
  @override
  Uri get appLink {
    final queryParameters = <String, String>{
      'username': username,
      'text': ?message,
    };
    final link = Uri(
      scheme: 'whatsapp',
      host: 'send',
      queryParameters: queryParameters,
    );
    // Uri omits '=' for empty values; preserve an explicitly empty message.
    return message == '' ? link.replace(query: '${link.query}=') : link;
  }

  /// The click-to-chat web link for [username] when WhatsApp cannot open.
  @override
  Uri get fallbackLink {
    final queryParameters = <String, String>{
      'text': ?message,
    };
    final link = Uri(
      scheme: 'https',
      host: 'wa.me',
      path: username,
      queryParameters: queryParameters.isNotEmpty ? queryParameters : null,
    );
    // Uri omits '=' for empty values; preserve an explicitly empty message.
    return message == '' ? link.replace(query: '${link.query}=') : link;
  }
}

/// An action to share text via the WhatsApp app.
///
/// This class extends [WhatsApp] and implements multiple interfaces to provide
/// comprehensive functionality for sharing text with fallback support.
class WhatsAppShareTextAction extends WhatsApp implements AppLinkAppAction, Fallbackable {
  /// Creates a new [WhatsAppShareTextAction] instance.
  ///
  /// Parameters:
  /// - [text]: The text to share.
  WhatsAppShareTextAction({
    required this.text,
  });

  /// The text to share.
  final String text;

  /// The app link URL for sharing text via the WhatsApp app.
  @override
  Uri get appLink {
    final queryParameters = <String, String>{
      'text': text,
    };
    return Uri(
      scheme: 'whatsapp',
      host: 'send',
      queryParameters: queryParameters,
    );
  }

  /// The fallback link to use when the WhatsApp app cannot be opened.
  ///
  /// This URL opens the WhatsApp click-to-chat web interface.
  @override
  Uri get fallbackLink {
    final queryParameters = <String, String>{
      'text': text,
    };
    return Uri(
      scheme: 'https',
      host: 'wa.me',
      queryParameters: queryParameters,
    );
  }
}
