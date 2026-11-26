import 'package:deeplink_x/src/src.dart';

/// Netflix application.
///
/// Provides deep links for opening Netflix titles and playback links.
///
/// iOS query scheme in `LSApplicationQueriesSchemes`: `nflx`.
/// Android visibility query: `<package android:name="com.netflix.mediaclient" />`.
///
/// ```dart
/// await DeeplinkX().launchApp(Netflix.open());
/// ```
///
/// [Provider guide](https://p-hatan.com/deeplink-x/apps/netflix/).
class Netflix extends App implements DownloadableApp, CatalogProvider {
  /// Creates a new [Netflix] instance.
  Netflix();

  /// Creates an action to open the Netflix app.
  factory Netflix.open() => Netflix();

  @override
  String get providerId => 'netflix';

  /// Store actions for Netflix.
  @override
  List<StoreOpenAppPageAction> get storeActions => [
    PlayStore.openAppPage(packageName: 'com.netflix.mediaclient'),
    IOSAppStore.openAppPage(appId: '363590051', appName: 'netflix'),
    MicrosoftStore.openAppPage(productId: '9wzdncrfj3tj'),
  ];

  /// Android package name for Netflix.
  @override
  String get androidPackageName => 'com.netflix.mediaclient';

  /// Custom scheme for Netflix.
  @override
  String get customScheme => 'nflx';

  /// macOS bundle identifier is not provided by this integration.
  @override
  String? get macosBundleIdentifier => null;

  /// Supported platforms for Netflix.
  @override
  List<PlatformType> get supportedPlatforms => [PlatformType.ios, PlatformType.android, PlatformType.windows];

  /// Netflix web fallback.
  @override
  Uri get website => Uri.parse('https://www.netflix.com');

  /// Creates an action to open a Netflix title page.
  static NetflixOpenTitleAction openTitle({
    required String titleId,
  }) => NetflixOpenTitleAction(
    titleId: titleId,
  );

  /// Creates an action to open Netflix playback for a title.
  static NetflixWatchTitleAction watchTitle({
    required String titleId,
  }) => NetflixWatchTitleAction(
    titleId: titleId,
  );
}

/// Opens a Netflix title page.
class NetflixOpenTitleAction extends Netflix implements AppLinkAppAction, Fallbackable {
  /// Creates a new [NetflixOpenTitleAction].
  NetflixOpenTitleAction({
    required this.titleId,
  });

  /// The Netflix title identifier.
  final String titleId;

  /// Native Netflix title link.
  @override
  Uri get appLink => Uri.parse('nflx://www.netflix.com/title/$titleId');

  /// Web fallback for the title.
  @override
  Uri get fallbackLink => Uri(
    scheme: 'https',
    host: 'www.netflix.com',
    pathSegments: ['title', titleId],
  );
}

/// Opens Netflix playback for a title.
class NetflixWatchTitleAction extends Netflix implements AppLinkAppAction, Fallbackable {
  /// Creates a new [NetflixWatchTitleAction].
  NetflixWatchTitleAction({
    required this.titleId,
  });

  /// The Netflix title identifier.
  final String titleId;

  /// Native Netflix watch link.
  @override
  Uri get appLink => Uri.parse('nflx://www.netflix.com/watch/$titleId');

  /// Web fallback for playback.
  @override
  Uri get fallbackLink => Uri(
    scheme: 'https',
    host: 'www.netflix.com',
    pathSegments: ['watch', titleId],
  );
}
