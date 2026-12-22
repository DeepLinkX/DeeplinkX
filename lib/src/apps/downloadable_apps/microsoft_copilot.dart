import 'package:deeplink_x/src/core/core.dart';

/// MicrosoftCopilot destination. Confirm the installed edition handles the link.
final class MicrosoftCopilot extends ProviderDestination implements Fallbackable {
  MicrosoftCopilot._(Uri link)
    : super('microsoft_copilot', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.microsoft.copilot');

  /// Opens an existing MicrosoftCopilot link without creating a share or changing access.
  factory MicrosoftCopilot.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'copilot.microsoft.com'}.contains(link.host) ||
        !RegExp(r'^/shares?/[^/]+$').hasMatch(link.path)) {
      throw ArgumentError('Expected an HTTPS MicrosoftCopilot destination.');
    }
    return MicrosoftCopilot._(link);
  }

  @override
  Uri get fallbackLink => website;
}
