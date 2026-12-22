import 'package:deeplink_x/src/core/core.dart';

/// RedNote destination. Confirm the installed edition handles the link.
final class RedNote extends ProviderDestination implements Fallbackable {
  RedNote._(Uri link)
    : super('red_note', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.xingin.xhs');

  /// Opens an existing RedNote link without creating a share or changing access.
  factory RedNote.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'www.xiaohongshu.com', 'xhslink.com', 'www.rednote.com'}.contains(link.host) ||
        link.pathSegments.where((part) => part.isNotEmpty).isEmpty) {
      throw ArgumentError('Expected an HTTPS RedNote destination.');
    }
    return RedNote._(link);
  }

  @override
  Uri get fallbackLink => website;
}
