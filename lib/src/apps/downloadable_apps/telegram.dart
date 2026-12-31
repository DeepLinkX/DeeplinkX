import 'package:deeplink_x/src/src.dart';

/// Telegram application.
///
/// This class implements the [DownloadableApp] interface to provide capabilities
/// for interacting with the Telegram app on various platforms.
///
/// iOS query scheme in `LSApplicationQueriesSchemes`: `tg`.
/// Android visibility query: `<package android:name="org.telegram.messenger" />`.
///
/// ```dart
/// await DeeplinkX().launchApp(Telegram.open());
/// ```
///
/// [Provider guide](https://p-hatan.com/deeplink-x/apps/telegram/).
class Telegram extends App implements DownloadableApp, CatalogProvider {
  /// Creates a new [Telegram] instance.
  Telegram();

  /// Creates an action to open the Telegram app.
  ///
  /// Returns a [Telegram] instance that can be used to open the Telegram app.
  factory Telegram.open() => Telegram();

  @override
  String get providerId => 'telegram';

  /// A list of actions to open the Telegram app's page in various app stores.
  @override
  List<StoreOpenAppPageAction> get storeActions => [
    PlayStore.openAppPage(packageName: 'org.telegram.messenger'),
    HuaweiAppGalleryStore.openAppPage(
      packageName: 'org.telegram.messenger',
      appId: 'C101184875',
    ),
    IOSAppStore.openAppPage(
      appId: '686449807',
      appName: 'telegram-messenger',
    ),
    MicrosoftStore.openAppPage(productId: '9nztwsqntd0s'),
    MacAppStore.openAppPage(appId: '747648890', appName: 'telegram'),
  ];

  /// The Android package name for the Telegram app.
  @override
  String get androidPackageName => 'org.telegram.messenger';

  /// The custom URL scheme for the Telegram app.
  @override
  String get customScheme => 'tg';

  /// The MacOS bundle identifier for the Telegram app.
  @override
  String get macosBundleIdentifier => 'ru.keepcoder.Telegram';

  /// The platforms that the Telegram app supports.
  @override
  List<PlatformType> get supportedPlatforms => [
    PlatformType.ios,
    PlatformType.android,
    PlatformType.windows,
    PlatformType.macos,
    PlatformType.linux,
  ];

  /// The web URL for Telegram.
  @override
  Uri get website => Uri.parse('https://telegram.org');

  /// Creates an action to open a specific profile in the Telegram app.
  ///
  /// Parameters:
  /// - [username]: The username of the profile to open (e.g. 'telegram').
  ///
  /// Returns a [TelegramOpenProfileAction] instance that can be used to open
  /// the specified profile in the Telegram app.
  static TelegramOpenProfileAction openProfile({
    required String username,
  }) => TelegramOpenProfileAction(
    username: username,
  );

  /// Creates an action to open a specific profile by phone number in the Telegram app.
  ///
  /// Parameters:
  /// - [phoneNumber]: The phone number of the profile to open (e.g. '1234567890').
  ///
  /// Returns a [TelegramOpenProfileByPhoneNumberAction] instance that can be used to open
  /// the specified profile in the Telegram app.
  static TelegramOpenProfileByPhoneNumberAction openProfileByPhoneNumber({
    required String phoneNumber,
  }) => TelegramOpenProfileByPhoneNumberAction(
    phoneNumber: phoneNumber,
  );

  /// Creates an action to send a message to a specific user in the Telegram app.
  ///
  /// Parameters:
  /// - [username]: The username of the recipient (e.g. 'telegram').
  /// - [message]: The message to send (e.g. 'Hello, how are you?').
  ///
  /// Returns a [TelegramSendMessageAction] instance that can be used to send
  /// a message to the specified user in the Telegram app.
  static TelegramSendMessageAction sendMessage({
    required String username,
    required String message,
  }) => TelegramSendMessageAction(
    username: username,
    message: message,
  );

  /// Creates an action to send a message to a specific user by phone number in the Telegram app.
  ///
  /// Parameters:
  /// - [phoneNumber]: The phone number of the recipient (e.g. '1234567890').
  /// - [message]: The message to send (e.g. 'Hello, how are you?').
  ///
  /// Returns a [TelegramSendMessageByPhoneNumberAction] instance that can be used to send
  /// a message to the specified user in the Telegram app.
  static TelegramSendMessageByPhoneNumberAction sendMessageByPhoneNumber({
    required String phoneNumber,
    required String message,
  }) => TelegramSendMessageByPhoneNumberAction(
    phoneNumber: phoneNumber,
    message: message,
  );

  /// Encodes a message for use in Telegram deep links.
  ///
  /// This method ensures messages are properly formatted, especially if they
  /// begin with '@' which could trigger inline queries.
  ///
  /// Parameters:
  /// - [message]: The message to encode.
  ///
  /// Returns an encoded string suitable for use in Telegram deep links.
  String _getEncodedMessage(String message) {
    String encodedMessage = message;

    if (encodedMessage.startsWith('@')) {
      encodedMessage = ' $encodedMessage'; // Prepend whitespace to avoid triggering inline query
    }

    return Uri.encodeComponent(encodedMessage);
  }

  /// Opens a public channel or group message.
  static TelegramLinkAction openMessage({required String username, required int messageId}) =>
      TelegramLinkAction._message(username, messageId);

  /// Previews an invitation. The user decides whether to join.
  static TelegramLinkAction openInvite({required String token}) => TelegramLinkAction._invite(token);

  /// Open a Telegram bot.
  static TelegramStartBotAction startBot({required String username, String? parameter}) {
    if (!RegExp(r'^[A-Za-z][A-Za-z0-9_]{0,31}$').hasMatch(username) ||
        (parameter != null && !RegExp(r'^[A-Za-z0-9_-]{1,64}$').hasMatch(parameter))) {
      throw ArgumentError('Invalid bot username or start parameter');
    }
    return TelegramStartBotAction._(
      Uri(scheme: 'tg', host: 'resolve', queryParameters: {'domain': username, 'start': ?parameter}),
      Uri.https('t.me', '/$username', parameter == null ? null : {'start': parameter}),
    );
  }

  /// Share a link through Telegram.
  static TelegramShareUrlAction shareUrl({required Uri url, String? text}) {
    if (!url.isScheme('https') || url.host.isEmpty || url.userInfo.isNotEmpty) {
      throw ArgumentError('Expected an HTTPS URL without user information');
    }
    final params = {'url': url.toString(), 'text': ?text};
    return TelegramShareUrlAction._(
      Uri(scheme: 'tg', host: 'msg_url', queryParameters: params),
      Uri.https('t.me', '/share/url', params),
    );
  }
}

/// An action to open a specific profile in the Telegram app.
///
/// This class extends [Telegram] and implements multiple interfaces to provide
/// comprehensive functionality for opening profiles with fallback support.
class TelegramOpenProfileAction extends Telegram implements AppLinkAppAction, Fallbackable {
  /// Creates a new [TelegramOpenProfileAction] instance.
  ///
  /// Parameters:
  /// - [username]: The username of the profile to open.
  TelegramOpenProfileAction({
    required this.username,
  });

  /// The username of the profile to open.
  final String username;

  /// The app link URL for opening the specified profile in the Telegram app.
  @override
  Uri get appLink => Uri.parse('tg://resolve?domain=$username&profile');

  /// The fallback link to use when the Telegram app cannot be opened.
  ///
  /// This URL opens the specified profile on the Telegram web interface.
  @override
  Uri get fallbackLink => Uri.parse('https://t.me/$username?profile');
}

/// An action to open a specific profile by phone number in the Telegram app.
///
/// This class extends [Telegram] and implements multiple interfaces to provide
/// comprehensive functionality for opening profiles with fallback support.
class TelegramOpenProfileByPhoneNumberAction extends Telegram implements AppLinkAppAction, Fallbackable {
  /// Creates a new [TelegramOpenProfileByPhoneNumberAction] instance.
  ///
  /// Parameters:
  /// - [phoneNumber]: The phone number of the profile to open.
  TelegramOpenProfileByPhoneNumberAction({
    required this.phoneNumber,
  });

  /// The phone number of the profile to open.
  final String phoneNumber;

  /// The app link URL for opening the specified profile by phone number in the Telegram app.
  @override
  Uri get appLink => Uri.parse('tg://resolve?phone=$phoneNumber&profile');

  /// The fallback link to use when the Telegram app cannot be opened.
  ///
  /// This URL opens the specified profile on the Telegram web interface.
  @override
  Uri get fallbackLink => Uri.parse('https://t.me/+$phoneNumber?profile');
}

/// An action to send a message to a specific user in the Telegram app.
///
/// This class extends [Telegram] and implements multiple interfaces to provide
/// comprehensive functionality for sending messages with fallback support.
class TelegramSendMessageAction extends Telegram implements AppLinkAppAction, Fallbackable {
  /// Creates a new [TelegramSendMessageAction] instance.
  ///
  /// Parameters:
  /// - [username]: The username of the recipient.
  /// - [message]: The message to send.
  TelegramSendMessageAction({
    required this.username,
    required this.message,
  });

  /// The username of the recipient.
  final String username;

  /// The message to send.
  final String message;

  /// The app link URL for sending a message to the specified user in the Telegram app.
  @override
  Uri get appLink {
    final encodedMessage = _getEncodedMessage(message);
    return Uri.parse('tg://resolve?domain=$username&text=$encodedMessage');
  }

  /// The fallback link to use when the Telegram app cannot be opened.
  ///
  /// This URL opens the chat with the specified user on the Telegram web interface.
  @override
  Uri get fallbackLink {
    final encodedMessage = _getEncodedMessage(message);
    return Uri.parse('https://t.me/$username?text=$encodedMessage');
  }
}

/// An action to send a message to a specific user by phone number in the Telegram app.
///
/// This class extends [Telegram] and implements multiple interfaces to provide
/// comprehensive functionality for sending messages with fallback support.
class TelegramSendMessageByPhoneNumberAction extends Telegram implements AppLinkAppAction, Fallbackable {
  /// Creates a new [TelegramSendMessageByPhoneNumberAction] instance.
  ///
  /// Parameters:
  /// - [phoneNumber]: The phone number of the recipient.
  /// - [message]: The message to send.
  TelegramSendMessageByPhoneNumberAction({
    required this.phoneNumber,
    required this.message,
  });

  /// The phone number of the recipient.
  final String phoneNumber;

  /// The message to send.
  final String message;

  /// The app link URL for sending a message to the specified user by phone number in the Telegram app.
  @override
  Uri get appLink {
    final encodedMessage = _getEncodedMessage(message);
    return Uri.parse('tg://resolve?phone=$phoneNumber&text=$encodedMessage');
  }

  /// The fallback link to use when the Telegram app cannot be opened.
  ///
  /// This URL opens the chat with the specified user on the Telegram web interface.
  @override
  Uri get fallbackLink {
    final encodedMessage = _getEncodedMessage(message);
    return Uri.parse('https://t.me/+$phoneNumber?text=$encodedMessage');
  }
}

/// Open a Telegram bot using the corresponding native and HTTPS destinations.
final class TelegramStartBotAction extends Telegram implements AppLinkAppAction, Fallbackable {
  TelegramStartBotAction._(this.appLink, this.fallbackLink);
  @override
  final Uri appLink;
  @override
  final Uri fallbackLink;
}

/// Share a link through Telegram using the corresponding native and HTTPS destinations.
final class TelegramShareUrlAction extends Telegram implements AppLinkAppAction, Fallbackable, ShareAction {
  TelegramShareUrlAction._(this.appLink, this.fallbackLink);
  @override
  final Uri appLink;
  @override
  final Uri fallbackLink;
}

/// TelegramLinkAction destination. Uses the target platform’s registered handler.
final class TelegramLinkAction extends ProviderDestination implements Fallbackable {
  TelegramLinkAction._(Uri link)
    : super('telegram', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
        PlatformType.windows: _native(link),
        PlatformType.macos: _native(link),
        PlatformType.linux: _native(link),
      }, androidPackageName: 'org.telegram.messenger');

  /// Public channel or group message.
  factory TelegramLinkAction._message(String username, int messageId) {
    if (!RegExp(r'^[A-Za-z][A-Za-z0-9_]{3,31}$').hasMatch(username) || messageId < 1) {
      throw ArgumentError('Invalid Telegram message identity.');
    }
    return TelegramLinkAction._(Uri.https('t.me', '/$username/$messageId'));
  }

  /// Private invitation preview.
  factory TelegramLinkAction._invite(String token) {
    if (!RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(token)) {
      throw ArgumentError('Invalid Telegram invitation.');
    }
    return TelegramLinkAction._(Uri.https('t.me', '/+$token'));
  }

  static Uri _native(Uri link) => link.pathSegments.first.startsWith('+')
      ? Uri(scheme: 'tg', host: 'join', queryParameters: {'invite': link.pathSegments.first.substring(1)})
      : Uri(
          scheme: 'tg',
          host: 'resolve',
          queryParameters: {
            'domain': link.pathSegments.first,
            if (link.pathSegments.length == 2) 'post': link.pathSegments.last,
          },
        );
  @override
  Uri get fallbackLink => website;
}
