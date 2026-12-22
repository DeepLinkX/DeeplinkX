import 'package:deeplink_x/src/core/core.dart';

/// Gemini destination. Confirm the installed edition handles the link.
final class Gemini extends ProviderDestination implements Fallbackable {
  Gemini._(Uri link)
    : super('gemini', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.google.android.apps.bard');

  /// Opens an existing Gemini link without creating a share or changing access.
  factory Gemini.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'gemini.google.com'}.contains(link.host) ||
        !RegExp(r'^/share/[a-zA-Z0-9_-]+$').hasMatch(link.path)) {
      throw ArgumentError('Expected an HTTPS Gemini destination.');
    }
    return Gemini._(link);
  }

  @override
  Uri get fallbackLink => website;
}
