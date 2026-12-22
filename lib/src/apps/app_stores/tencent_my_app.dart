import 'package:deeplink_x/src/core/core.dart';

/// TencentMyApp destination. Confirm the installed edition handles the link.
final class TencentMyApp extends ProviderDestination implements Fallbackable, StoreOpenAppPageAction {
  TencentMyApp._(Uri link)
    : super('tencent_my_app', link, {
        PlatformType.android: link,
      }, androidPackageName: 'com.tencent.android.qqdownloader');

  /// Opens an existing TencentMyApp link without creating a share or changing access.
  factory TencentMyApp.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'sj.qq.com'}.contains(link.host) ||
        !RegExp(r'^/appdetail/[^/]+$').hasMatch(link.path)) {
      throw ArgumentError('Expected an HTTPS TencentMyApp destination.');
    }
    return TencentMyApp._(link);
  }

  @override
  Uri get fallbackLink => website;
  @override
  PlatformType get platform => PlatformType.android;
}
