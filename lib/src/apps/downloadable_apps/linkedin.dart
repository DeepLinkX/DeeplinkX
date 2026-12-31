import 'package:deeplink_x/src/src.dart';

/// LinkedIn application.
///
/// This class implements the [DownloadableApp] interface to provide capabilities
/// for interacting with the LinkedIn app on various platforms.
///
/// iOS query scheme in `LSApplicationQueriesSchemes`: `linkedin`.
/// Android visibility query: `<package android:name="com.linkedin.android" />`.
///
/// ```dart
/// await DeeplinkX().launchApp(LinkedIn.open());
/// ```
///
/// [Provider guide](https://p-hatan.com/deeplink-x/apps/linkedin/).
class LinkedIn extends App implements DownloadableApp, CatalogProvider {
  /// Creates a new [LinkedIn] instance.
  LinkedIn();

  /// Creates an action to open the LinkedIn app.
  ///
  /// Returns a [LinkedIn] instance that can be used to open the LinkedIn app.
  factory LinkedIn.open() => LinkedIn();

  /// Opens a link composer without publishing.
  static LinkedInShareUrlAction shareUrl({required Uri url}) => LinkedInShareUrlAction._shareUrl(url: url);

  @override
  String get providerId => 'linkedin';

  /// A list of actions to open the LinkedIn app's page in various app stores.
  @override
  List<StoreOpenAppPageAction> get storeActions => [
    PlayStore.openAppPage(packageName: 'com.linkedin.android'),
    IOSAppStore.openAppPage(
      appId: '288429040',
      appName: 'linkedin-network-job-finder',
    ),
  ];

  /// The Android package name for the LinkedIn app.
  @override
  String get androidPackageName => 'com.linkedin.android';

  /// The custom URL scheme for the LinkedIn app.
  @override
  String get customScheme => 'linkedin';

  /// The MacOS bundle identifier for the LinkedIn app.
  @override
  String? macosBundleIdentifier;

  /// The platforms that the LinkedIn app supports.
  @override
  List<PlatformType> get supportedPlatforms => [PlatformType.ios, PlatformType.android];

  /// The web URL for LinkedIn.
  @override
  Uri get website => Uri.parse('https://www.linkedin.com');

  /// Creates an action to open a specific profile in the LinkedIn app.
  ///
  /// Parameters:
  /// - [profileId]: The profile ID or username of the profile to open (e.g. 'johndoe').
  ///
  /// Returns a [LinkedInOpenProfileAction] instance that can be used to open
  /// the specified profile in the LinkedIn app.
  static LinkedInOpenProfileAction openProfile({
    required String profileId,
  }) => LinkedInOpenProfileAction(
    profileId: profileId,
  );

  /// Creates an action to open a specific company page in the LinkedIn app.
  ///
  /// Parameters:
  /// - [companyId]: The company ID of the company page to open (e.g. 'johndoe').
  ///
  /// Returns a [LinkedInOpenCompanyAction] instance that can be used to open
  /// the specified company page in the LinkedIn app.
  static LinkedInOpenCompanyAction openCompany({
    required String companyId,
  }) => LinkedInOpenCompanyAction(
    companyId: companyId,
  );
}

/// An action to open a specific profile in the LinkedIn app.
///
/// This class extends [LinkedIn] and implements multiple interfaces to provide
/// comprehensive functionality for opening profiles with fallback support.
class LinkedInOpenProfileAction extends LinkedIn implements UniversalLinkAppAction, Fallbackable {
  /// Creates a new [LinkedInOpenProfileAction] instance.
  ///
  /// Parameters:
  /// - [profileId]: The profile ID or username of the profile to open.
  LinkedInOpenProfileAction({
    required this.profileId,
  });

  /// The profile ID or username of the profile to open.
  final String profileId;

  /// The universal link URL for opening the specified profile in the LinkedIn app.
  ///
  /// This URL can be used on any platform to open the profile in the LinkedIn app
  /// or website if the app is not available.
  @override
  Uri get universalLink => Uri(
    scheme: 'https',
    host: 'www.linkedin.com',
    path: 'in/$profileId',
  );

  /// The fallback link to use when the LinkedIn app cannot be opened.
  ///
  /// This returns the same URL as [universalLink] to open the profile on the LinkedIn website.
  @override
  Uri get fallbackLink => universalLink;
}

/// An action to open a specific company page in the LinkedIn app.
///
/// This class extends [LinkedIn] and implements multiple interfaces to provide
/// comprehensive functionality for opening company pages with fallback support.
class LinkedInOpenCompanyAction extends LinkedIn implements UniversalLinkAppAction, Fallbackable {
  /// Creates a new [LinkedInOpenCompanyAction] instance.
  ///
  /// Parameters:
  /// - [companyId]: The company ID of the company page to open.
  LinkedInOpenCompanyAction({
    required this.companyId,
  });

  /// The company ID of the company page to open.
  final String companyId;

  /// The universal link URL for opening the specified company page in the LinkedIn app.
  ///
  /// This URL can be used on any platform to open the company page in the LinkedIn app
  /// or website if the app is not available.
  @override
  Uri get universalLink => Uri(
    scheme: 'https',
    host: 'www.linkedin.com',
    path: 'company/$companyId',
  );

  /// The fallback link to use when the LinkedIn app cannot be opened.
  ///
  /// This returns the same URL as [universalLink] to open the company page on the LinkedIn website.
  @override
  Uri get fallbackLink => universalLink;
}

/// LinkedInShareUrlAction destination. Uses the target platform’s registered handler.
final class LinkedInShareUrlAction extends ProviderDestination implements Fallbackable, ShareAction {
  LinkedInShareUrlAction._(Uri link)
    : super('linkedin', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.linkedin.android');

  /// Prepares a link in the selected composer.
  factory LinkedInShareUrlAction._shareUrl({required Uri url}) {
    if (!url.isScheme('https') || url.host.isEmpty || url.userInfo.isNotEmpty) {
      throw ArgumentError('Expected an HTTPS link');
    }
    return LinkedInShareUrlAction._(Uri.https('www.linkedin.com', '/sharing/share-offsite/', {'url': url.toString()}));
  }

  @override
  Uri get fallbackLink => website;
}
