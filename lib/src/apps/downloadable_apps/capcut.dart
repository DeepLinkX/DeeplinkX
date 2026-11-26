import 'package:deeplink_x/src/src.dart';

/// CapCut application.
///
/// Provides deep links for opening CapCut and CapCut template links.
///
/// iOS query scheme in `LSApplicationQueriesSchemes`: `capcut`.
/// Android visibility query: `<package android:name="com.lemon.lvoverseas" />`.
///
/// ```dart
/// await DeeplinkX().launchApp(CapCut.open());
/// ```
///
/// [Provider guide](https://p-hatan.com/deeplink-x/apps/capcut/).
class CapCut extends App implements DownloadableApp, CatalogProvider {
  /// Creates a new [CapCut] instance.
  CapCut();

  /// Creates an action to open the CapCut app.
  factory CapCut.open() => CapCut();

  @override
  String get providerId => 'capcut';

  /// Store actions for CapCut.
  @override
  List<StoreOpenAppPageAction> get storeActions => [
    PlayStore.openAppPage(packageName: 'com.lemon.lvoverseas'),
    IOSAppStore.openAppPage(appId: '1500855883', appName: 'capcut-photo-video-editor'),
    MicrosoftStore.openAppPage(productId: 'xp9kn75rrb9nhs'),
  ];

  /// Android package name for CapCut.
  @override
  String get androidPackageName => 'com.lemon.lvoverseas';

  /// Custom scheme for CapCut.
  @override
  String get customScheme => 'capcut';

  /// macOS bundle identifier is not provided by this integration.
  @override
  String? get macosBundleIdentifier => null;

  /// Supported platforms for CapCut.
  @override
  List<PlatformType> get supportedPlatforms => [PlatformType.ios, PlatformType.android, PlatformType.windows];

  /// CapCut web fallback.
  @override
  Uri get website => Uri.parse('https://www.capcut.com');

  /// Creates an action to open a CapCut template link.
  static CapCutOpenTemplateAction openTemplate({
    required Uri templateLink,
  }) => CapCutOpenTemplateAction(
    templateLink: templateLink,
  );
}

/// Opens a CapCut template link.
class CapCutOpenTemplateAction extends CapCut implements UniversalLinkAppAction, Fallbackable {
  /// Creates a new [CapCutOpenTemplateAction].
  CapCutOpenTemplateAction({
    required this.templateLink,
  });

  /// The CapCut template link.
  final Uri templateLink;

  /// The CapCut template universal link.
  @override
  Uri get universalLink => templateLink;

  /// Web fallback for the template link.
  @override
  Uri get fallbackLink => universalLink;
}
