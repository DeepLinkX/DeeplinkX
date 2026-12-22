import 'package:deeplink_x/src/core/core.dart';

/// LineAccount destination. Confirm the installed edition handles the link.
final class LineAccount extends ProviderDestination implements Fallbackable {
  LineAccount._(Uri link)
    : super('line_account', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'jp.naver.line.android');

  /// Opens an existing LineAccount link without creating a share or changing access.
  factory LineAccount.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'line.me'}.contains(link.host) ||
        !RegExp('^/R/(ti/p|oaMessage)/.+').hasMatch(link.path)) {
      throw ArgumentError('Expected an HTTPS LineAccount destination.');
    }
    return LineAccount._(link);
  }

  @override
  Uri get fallbackLink => website;
}
