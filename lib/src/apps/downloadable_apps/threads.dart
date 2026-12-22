import 'package:deeplink_x/src/src.dart';

/// Threads application.
///
/// This class implements the [DownloadableApp] interface to provide capabilities
/// for interacting with the Threads app on supported platforms.
///
/// iOS query scheme in `LSApplicationQueriesSchemes`: `barcelona`.
/// Android visibility query: `<package android:name="com.instagram.barcelona" />`.
/// Include Android VIEW queries for `barcelona`.
///
/// ```dart
/// await DeeplinkX().launchApp(Threads.open());
/// ```
///
/// [Provider guide](https://p-hatan.com/deeplink-x/apps/threads/).
class Threads extends App implements DownloadableApp, CatalogProvider {
  /// Creates a new [Threads] instance.
  Threads();

  /// Creates an action to open the Threads app.
  ///
  /// Returns a [Threads] instance that can be used to open the Threads app.
  factory Threads.open() => Threads();

  @override
  String get providerId => 'threads';

  /// A list of actions to open the Threads app's page in various app stores.
  @override
  List<StoreOpenAppPageAction> get storeActions => [
    PlayStore.openAppPage(packageName: 'com.instagram.barcelona'),
    IOSAppStore.openAppPage(
      appId: '6446901002',
      appName: 'threads-an-instagram-app',
    ),
  ];

  /// The Android package name for the Threads app.
  @override
  String get androidPackageName => 'com.instagram.barcelona';

  /// The custom URL scheme for the Threads app.
  @override
  String get customScheme => 'barcelona';

  /// The MacOS bundle identifier for the Threads app.
  @override
  String? macosBundleIdentifier;

  /// The platforms that the Threads app supports.
  @override
  List<PlatformType> get supportedPlatforms => [PlatformType.ios, PlatformType.android];

  /// The web URL for Threads.
  @override
  Uri get website => Uri.parse('https://www.threads.com');

  /// Creates an action to open a specific profile in the Threads app.
  static ThreadsOpenProfileAction openProfile({
    required String username,
  }) => ThreadsOpenProfileAction(
    username: username,
  );

  /// Creates an action to open a specific post in the Threads app.
  static ThreadsOpenPostAction openPost({
    required String username,
    required String postId,
  }) => ThreadsOpenPostAction(
    username: username,
    postId: postId,
  );

  /// Creates an action to open the replies view for a specific post.
  ///
  /// Threads surfaces replies on the post permalink, so this uses the same URL
  /// target as [openPost].
  static ThreadsOpenCommentsAction openComments({
    required String username,
    required String postId,
  }) => ThreadsOpenCommentsAction(
    username: username,
    postId: postId,
  );

  /// Creates an action to open Threads' compose flow with prefilled text.
  static ThreadsCreatePostAction createPost({
    required String text,
  }) => ThreadsCreatePostAction(
    text: text,
  );

  /// Creates an action to search Threads for [query].
  static ThreadsSearchAction search({
    required String query,
  }) => ThreadsSearchAction(
    query: query,
  );

  /// Creates an action to open a Threads topic tag.
  static ThreadsOpenTagAction openTag({
    required String tag,
  }) => ThreadsOpenTagAction(
    tag: tag,
  );
}

/// An action to open a specific profile in the Threads app.
class ThreadsOpenProfileAction extends Threads implements IntentAppLinkAction, AppLinkAppAction, Fallbackable {
  /// Creates a new [ThreadsOpenProfileAction] instance.
  ThreadsOpenProfileAction({
    required this.username,
  });

  /// The username of the profile to open.
  final String username;

  /// The app link URL for opening the specified profile in the Threads app.
  @override
  Uri get appLink => Uri(
    scheme: 'barcelona',
    host: 'user',
    queryParameters: {'username': username},
  );

  @override
  AndroidIntentOption get androidIntentOptions => AndroidIntentOption(
    action: 'action_view',
    data: fallbackLink.toString(),
    package: androidPackageName,
    flags: const [0x10000000],
  );

  /// The fallback link to use when the Threads app cannot be opened.
  @override
  Uri get fallbackLink => Uri(
    scheme: 'https',
    host: 'www.threads.com',
    path: '@$username',
  );
}

/// An action to open a specific post in the Threads app.
class ThreadsOpenPostAction extends Threads implements IntentAppLinkAction, UniversalLinkAppAction, Fallbackable {
  /// Creates a new [ThreadsOpenPostAction] instance.
  ThreadsOpenPostAction({
    required this.username,
    required this.postId,
  });

  /// The username that owns the post.
  final String username;

  /// The post identifier.
  final String postId;

  @override
  Uri get appLink => Uri(
    scheme: 'barcelona',
    host: 'media',
    queryParameters: {'shortcode': postId},
  );

  @override
  AndroidIntentOption get androidIntentOptions => AndroidIntentOption(
    action: 'action_view',
    data: universalLink.toString(),
    package: androidPackageName,
    flags: const [0x10000000],
  );

  /// The universal link URL for the specified Threads post.
  @override
  Uri get universalLink => Uri(
    scheme: 'https',
    host: 'www.threads.com',
    pathSegments: ['@$username', 'post', postId],
  );

  /// The fallback link to use when the Threads app cannot be opened.
  @override
  Uri get fallbackLink => universalLink;
}

/// An action to open the replies/comments view for a specific Threads post.
class ThreadsOpenCommentsAction extends ThreadsOpenPostAction {
  /// Creates a new [ThreadsOpenCommentsAction] instance.
  ThreadsOpenCommentsAction({
    required super.username,
    required super.postId,
  });
}

/// An action to open the Threads compose flow with prefilled text.
class ThreadsCreatePostAction extends Threads
    implements ShareAction, IntentAppLinkAction, AppLinkAppAction, Fallbackable {
  /// Creates a new [ThreadsCreatePostAction] instance.
  ThreadsCreatePostAction({
    required this.text,
  });

  /// The text to prefill in the compose flow.
  final String text;

  /// The app link URL for opening the compose flow in the Threads app.
  @override
  Uri get appLink => Uri(
    scheme: 'barcelona',
    host: 'create',
    queryParameters: {'text': text},
  );

  @override
  AndroidIntentOption get androidIntentOptions => AndroidIntentOption(
    action: 'android.intent.action.SEND',
    arguments: {'android.intent.extra.TEXT': text},
    package: androidPackageName,
    type: 'text/plain',
    flags: const [0x10000000],
  );

  /// The fallback link to use when the Threads app cannot be opened.
  @override
  Uri get fallbackLink => Uri(
    scheme: 'https',
    host: 'www.threads.com',
    pathSegments: ['intent', 'post'],
    queryParameters: {'text': text},
  );
}

/// An action to search Threads for a text query.
class ThreadsSearchAction extends Threads implements IntentAppLinkAction, AppLinkAppAction, Fallbackable {
  /// Creates a new [ThreadsSearchAction] instance.
  ThreadsSearchAction({
    required String query,
  }) : query = _requireNonBlank(query, 'query');

  /// The text to search for.
  final String query;

  @override
  Uri get appLink => Uri(
    scheme: 'barcelona',
    host: 'search',
    queryParameters: {'search_text': query},
  );

  @override
  AndroidIntentOption get androidIntentOptions => AndroidIntentOption(
    action: 'action_view',
    data: fallbackLink.toString(),
    package: androidPackageName,
    flags: const [0x10000000],
  );

  @override
  Uri get fallbackLink => Uri(
    scheme: 'https',
    host: 'www.threads.com',
    path: '/search',
    queryParameters: {'q': query},
  );
}

/// An action to open a Threads topic tag.
class ThreadsOpenTagAction extends Threads implements IntentAppLinkAction, AppLinkAppAction, Fallbackable {
  /// Creates a new [ThreadsOpenTagAction] instance.
  ThreadsOpenTagAction({
    required String tag,
  }) : tag = _requireNonBlank(tag, 'tag');

  /// The topic tag to open.
  final String tag;

  @override
  Uri get appLink => Uri(
    scheme: 'barcelona',
    host: 'tag',
    pathSegments: [tag],
  );

  @override
  AndroidIntentOption get androidIntentOptions => AndroidIntentOption(
    action: 'action_view',
    data: fallbackLink.toString(),
    package: androidPackageName,
    flags: const [0x10000000],
  );

  @override
  Uri get fallbackLink => Uri(
    scheme: 'https',
    host: 'www.threads.com',
    pathSegments: ['tag', tag],
  );
}

String _requireNonBlank(String value, String name) {
  if (value.trim().isEmpty) {
    throw ArgumentError.value(value, name, 'must not be blank');
  }
  return value;
}
