import 'package:deeplink_x/src/core/core.dart';

/// Messenger destination. Confirm the installed edition handles the link.
final class Messenger extends ProviderDestination implements Fallbackable {
  Messenger._(Uri link)
    : super('messenger', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.facebook.orca');

  /// Opens an existing Messenger link without creating a share or changing access.
  factory Messenger.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'m.me'}.contains(link.host) ||
        !RegExp(r'^/[A-Za-z0-9_.-]+$').hasMatch(link.path)) {
      throw ArgumentError('Expected an HTTPS Messenger destination.');
    }
    return Messenger._(link);
  }

  @override
  Uri get fallbackLink => website;
}
