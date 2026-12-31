import 'package:deeplink_x/src/src.dart';

/// Launches Bluesky on Android and iOS.
class Bluesky extends App implements DownloadableApp, CatalogProvider {
  /// Creates the app descriptor.
  Bluesky();

  /// Opens the app without starting a draft.
  factory Bluesky.open() => Bluesky();

  /// Opens the Bluesky composer with editable text.
  static BlueskyCreatePostAction createPost({required String text}) {
    if (text.trim().isEmpty) {
      throw ArgumentError('Enter text to share.');
    }
    return BlueskyCreatePostAction._(text);
  }

  @override
  String get providerId => 'bluesky';
  @override
  List<StoreOpenAppPageAction> get storeActions => [
    PlayStore.openAppPage(packageName: 'xyz.blueskyweb.app'),
    IOSAppStore.openAppPage(appId: '6444370199', appName: 'bluesky-social'),
  ];
  @override
  String get androidPackageName => 'xyz.blueskyweb.app';
  @override
  String? get macosBundleIdentifier => null;
  @override
  String? get customScheme => 'bluesky';
  @override
  List<PlatformType> get supportedPlatforms => [PlatformType.android, PlatformType.ios];
  @override
  Uri get website => Uri.parse('https://bsky.app/');
}

/// Draft a post with Bluesky.
final class BlueskyCreatePostAction extends Bluesky implements AppLinkAppAction, Fallbackable, ShareAction {
  BlueskyCreatePostAction._(this.text);

  /// Initial text. The user can edit it before publishing.
  final String text;
  @override
  Uri get appLink => Uri(scheme: 'bluesky', host: 'intent', path: '/compose', queryParameters: {'text': text});
  @override
  Uri get fallbackLink => Uri.https('bsky.app', '/intent/compose', {'text': text});
}
