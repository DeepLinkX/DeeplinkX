import 'package:deeplink_x/src/src.dart';

/// Snapchat application.
///
/// Provides deep links for opening Snapchat profiles.
///
/// iOS query scheme in `LSApplicationQueriesSchemes`: `snapchat`.
/// Android visibility query: `<package android:name="com.snapchat.android" />`.
///
/// ```dart
/// await DeeplinkX().launchApp(Snapchat.open());
/// ```
///
/// [Provider guide](https://p-hatan.com/deeplink-x/apps/snapchat/).
class Snapchat extends App implements DownloadableApp, CatalogProvider {
  /// Creates a new [Snapchat] instance.
  Snapchat();

  /// Creates an action to open the Snapchat app.
  factory Snapchat.open() => Snapchat();

  @override
  String get providerId => 'snapchat';

  /// Store actions for Snapchat.
  @override
  List<StoreOpenAppPageAction> get storeActions => [
    PlayStore.openAppPage(packageName: 'com.snapchat.android'),
    IOSAppStore.openAppPage(appId: '447188370', appName: 'snapchat'),
    MicrosoftStore.openAppPage(productId: '9pf9rtkmmq69'),
  ];

  /// Android package name for Snapchat.
  @override
  String get androidPackageName => 'com.snapchat.android';

  /// Custom scheme for Snapchat.
  @override
  String get customScheme => 'snapchat';

  /// macOS bundle identifier is not provided by this integration.
  @override
  String? get macosBundleIdentifier => null;

  /// Supported platforms for Snapchat.
  @override
  List<PlatformType> get supportedPlatforms => [PlatformType.ios, PlatformType.android, PlatformType.windows];

  /// Snapchat web fallback.
  @override
  Uri get website => Uri.parse('https://www.snapchat.com');

  /// Creates an action to open a Snapchat profile by username.
  static SnapchatOpenProfileAction openProfile({
    required String username,
  }) => SnapchatOpenProfileAction(
    username: username,
  );
}

/// Opens a Snapchat profile by username.
class SnapchatOpenProfileAction extends Snapchat implements UniversalLinkAppAction, Fallbackable {
  /// Creates a new [SnapchatOpenProfileAction].
  SnapchatOpenProfileAction({
    required this.username,
  });

  /// The Snapchat username.
  final String username;

  /// The Snapchat profile universal link.
  @override
  Uri get universalLink => Uri(
    scheme: 'https',
    host: 'www.snapchat.com',
    pathSegments: ['add', username],
  );

  /// Web fallback for the profile.
  @override
  Uri get fallbackLink => universalLink;
}
