import 'package:deeplink_x/src/core/core.dart';

/// Medium destination. Confirm the installed edition handles the link.
final class Medium extends ProviderDestination implements Fallbackable {
  Medium._(Uri link)
    : super('medium', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.medium.reader');

  /// Opens an existing Medium link without creating a share or changing access.
  factory Medium.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !(link.host == 'medium.com' || link.host.endsWith('.medium.com')) ||
        link.pathSegments.where((part) => part.isNotEmpty).isEmpty) {
      throw ArgumentError('Expected an HTTPS Medium destination.');
    }
    return Medium._(link);
  }

  @override
  Uri get fallbackLink => website;
}
