import 'package:deeplink_x/src/core/core.dart';
import 'package:deeplink_x/src/core/current_app_listing.dart';

/// Myket Store application for Android.
///
/// This class implements the [StoreApp] interface to provide capabilities
/// for interacting with the Myket store on Android devices. Myket is
/// a popular app store in Iran.
///
/// Android visibility query: `<package android:name="ir.mservices.market" />`.
///
/// ```dart
/// await DeeplinkX().launchApp(MyketStore.open());
/// ```
///
/// [Provider guide](https://p-hatan.com/deeplink-x/stores/myket/).
class MyketStore implements StoreApp, CatalogProvider {
  /// Creates a new [MyketStore] instance.
  MyketStore();

  /// Creates an action to open the Myket app.
  ///
  /// Returns a [MyketStore] instance that can be used to open the Myket app.
  factory MyketStore.open() => MyketStore();

  @override
  String get providerId => 'myket';

  /// The platform this store app is associated with (Android).
  @override
  PlatformType get platform => PlatformType.android;

  /// The Android package name for the Myket app.
  @override
  String get androidPackageName => 'ir.mservices.market';

  /// The MacOS bundle identifier for the Myket app (not applicable for Android).
  @override
  String? get macosBundleIdentifier => null;

  /// The platforms that the Myket app supports.
  @override
  List<PlatformType> get supportedPlatforms => [PlatformType.android];

  /// The custom URL scheme for the Myket app.
  @override
  String get customScheme => 'myket';

  /// The web URL for the Myket store.
  @override
  Uri get website => Uri.parse('https://myket.ir');

  /// Creates an action to open a specific app's page in the Myket store.
  ///
  /// Parameters:
  /// - [packageName]: The package name of the app to open in the Myket store.
  /// - [referrer]: Optional referrer parameter for tracking (e.g. 'utm_source=test_app').
  ///
  /// Returns a [MyketStoreOpenAppPageAction] instance that can be used to open
  /// the specified app's page in the Myket store.
  static MyketStoreOpenAppPageAction openAppPage({
    required String packageName,
    String? referrer,
  }) => MyketStoreOpenAppPageAction(
    packageName: packageName,
    referrer: referrer,
  );

  /// Creates an action to rate a specific app in the Myket store.
  ///
  /// Parameters:
  /// - [packageName]: The package name of the app to rate in the Myket store.
  ///
  /// Returns a [MyketStoreRateAppAction] instance that can be used to open
  /// the rating page for the specified app in the Myket store.
  static MyketStoreRateAppAction rateApp({
    required String packageName,
  }) => MyketStoreRateAppAction(
    packageName: packageName,
  );

  /// Builds a listing for the Android application running this plugin.
  static StoreOpenAppPageAction openCurrentAppPage({String? referrer}) =>
      CurrentAppListing(MyketStore(), (id) => openAppPage(packageName: id, referrer: referrer));
}

/// An action to open a specific app's page in the Myket store.
///
/// This class extends [MyketStore] and implements multiple interfaces to provide
/// comprehensive functionality for opening app pages with fallback support.
class MyketStoreOpenAppPageAction extends MyketStore implements AppLinkAppAction, Fallbackable, StoreOpenAppPageAction {
  /// Creates a new [MyketStoreOpenAppPageAction] instance.
  ///
  /// Parameters:
  /// - [packageName]: The package name of the app to open in the Myket store.
  /// - [referrer]: Optional referrer parameter for tracking.
  MyketStoreOpenAppPageAction({
    required this.packageName,
    this.referrer,
  });

  /// The package name of the app to open in the Myket store.
  final String packageName;

  /// Optional referrer parameter for tracking.
  final String? referrer;

  /// The app link URL for opening the specified app in the Myket app.
  @override
  Uri get appLink {
    final queryParameters = <String, String>{
      'id': packageName,
      'referrer': ?referrer,
    };
    return Uri(
      scheme: 'myket',
      host: 'details',
      queryParameters: queryParameters,
    );
  }

  /// The fallback link to use when the Myket app cannot be opened.
  ///
  /// This URL opens the app's page on the Myket website.
  @override
  Uri get fallbackLink {
    final queryParameters = <String, String>{
      'referrer': ?referrer,
    };
    return Uri(
      scheme: 'https',
      host: 'myket.ir',
      pathSegments: ['app', packageName],
      queryParameters: queryParameters.isNotEmpty ? queryParameters : null,
    );
  }
}

/// An action to rate a specific app in the Myket store.
///
/// This class extends [MyketStore] and implements [AppLinkAppAction] to provide
/// functionality for opening the rating page of an app in the Myket store.
class MyketStoreRateAppAction extends MyketStore implements AppLinkAppAction {
  /// Creates a new [MyketStoreRateAppAction] instance.
  ///
  /// Parameters:
  /// - [packageName]: The package name of the app to rate in the Myket store.
  MyketStoreRateAppAction({
    required this.packageName,
  });

  /// The package name of the app to rate in the Myket store.
  final String packageName;

  /// The app link URL for opening the app's rating page in the Myket app.
  @override
  Uri get appLink {
    final queryParameters = <String, String>{'id': packageName};
    return Uri(
      scheme: 'myket',
      host: 'comment',
      queryParameters: queryParameters,
    );
  }
}
