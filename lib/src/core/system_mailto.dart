import 'package:deeplink_x/src/core/core.dart';

/// Compose email in the default mail client without assuming an installed provider.
final class SystemMail implements AppAction {
  /// Creates a request. The user must confirm the action in the destination app.
  SystemMail.compose({required MailDraft draft}) : uri = draft.toUri();

  /// The URI for iOS.
  final Uri uri;

  /// Android system request without a handler package.
  AndroidIntentOption get intent => AndroidIntentOption(action: 'android.intent.action.SENDTO', data: uri.toString());

  @override
  List<PlatformType> get supportedPlatforms => const [PlatformType.android, PlatformType.ios];
  @override
  String? get androidPackageName => null;
  @override
  String? get macosBundleIdentifier => null;
  @override
  String get customScheme => 'mailto';
  @override
  Uri get website => uri;
}
