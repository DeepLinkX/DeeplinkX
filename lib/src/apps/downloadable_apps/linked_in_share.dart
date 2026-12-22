import 'package:deeplink_x/src/core/core.dart';

/// LinkedInShare destination. Confirm the installed edition handles the link.
final class LinkedInShare extends ProviderDestination implements Fallbackable {
  LinkedInShare._(Uri link)
    : super('linked_in_share', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.linkedin.android');

  /// Prepares a link in the selected composer.
  factory LinkedInShare.shareUrl({required Uri url}) {
    if (!url.isScheme('https') || url.host.isEmpty || url.userInfo.isNotEmpty) {
      throw ArgumentError('Expected an HTTPS link');
    }
    return LinkedInShare._(Uri.https('www.linkedin.com', '/sharing/share-offsite/', {'url': url.toString()}));
  }

  @override
  Uri get fallbackLink => website;
}
