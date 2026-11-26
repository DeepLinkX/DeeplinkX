import 'package:deeplink_x/src/core/core.dart';

/// Describes an application outside the built-in catalog.
class CustomApp implements DownloadableApp {
  /// Creates an application with the identities used for native availability checks.
  const CustomApp({
    required this.website,
    required this.supportedPlatforms,
    this.androidPackageName,
    this.customScheme,
    this.macosBundleIdentifier,
    this.storeActions = const [],
  });

  @override
  final Uri website;

  @override
  final List<PlatformType> supportedPlatforms;

  @override
  final String? androidPackageName;

  @override
  final String? customScheme;

  @override
  final String? macosBundleIdentifier;

  @override
  final List<StoreOpenAppPageAction> storeActions;

  /// Creates a native URI action with an optional action-specific web destination.
  CustomAppAction action(Uri uri, {Uri? web}) =>
      web == null ? CustomAppAction(this, uri) : _WebUriAction(this, uri, web);

  /// Creates a targeted Android action with an optional URI for other platforms.
  CustomIntentAction intentAction(AndroidIntentOption options, {Uri? appLink, Uri? web}) => web == null
      ? CustomIntentAction(this, options, appLink: appLink)
      : _WebIntentAction(this, options, web, appLink: appLink);
}

/// A custom URI action using its parent application's identifiers.
class CustomAppAction extends _CustomAction implements AppLinkAppAction {
  /// Creates an action for [app].
  const CustomAppAction(super.app, this.appLink);

  @override
  final Uri appLink;
}

/// A custom Android intent action with an optional native link for other platforms.
class CustomIntentAction extends _CustomAction implements IntentAppLinkAction {
  /// Creates an intent action for [app].
  const CustomIntentAction(super.app, this.androidIntentOptions, {this.appLink});

  @override
  final AndroidIntentOption androidIntentOptions;

  @override
  final Uri? appLink;
}

class _WebUriAction extends CustomAppAction implements Fallbackable {
  const _WebUriAction(super.app, super.appLink, this.fallbackLink);

  @override
  final Uri fallbackLink;
}

class _WebIntentAction extends CustomIntentAction implements Fallbackable {
  const _WebIntentAction(super.app, super.androidIntentOptions, this.fallbackLink, {super.appLink});

  @override
  final Uri fallbackLink;
}

abstract class _CustomAction implements DownloadableApp, AppAction {
  const _CustomAction(this.app);

  /// Parent application.
  final CustomApp app;

  @override
  Uri get website => app.website;

  @override
  List<PlatformType> get supportedPlatforms => app.supportedPlatforms;

  @override
  String? get androidPackageName => app.androidPackageName;

  @override
  String? get customScheme => app.customScheme;

  @override
  String? get macosBundleIdentifier => app.macosBundleIdentifier;

  @override
  List<StoreOpenAppPageAction> get storeActions => app.storeActions;
}
