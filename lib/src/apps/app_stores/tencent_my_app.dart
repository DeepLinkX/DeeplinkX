import 'package:deeplink_x/src/core/core.dart';
import 'package:deeplink_x/src/utils/android_application_id.dart';

/// TencentMyApp destination. Uses the target platform’s registered handler.
final class TencentMyApp extends ProviderDestination implements Fallbackable, StoreOpenAppPageAction {
  TencentMyApp._(Uri link)
    : super('tencent_my_app', link, {
        PlatformType.android: link,
      }, androidPackageName: 'com.tencent.android.qqdownloader');

  /// Builds the app page destination for TencentMyApp.
  factory TencentMyApp.openAppPage({required String packageName}) {
    if (!isAndroidApplicationId(packageName)) {
      throw ArgumentError('Invalid TencentMyApp destination.');
    }
    return TencentMyApp._(Uri.parse('https://sj.qq.com/appdetail/$packageName'));
  }

  /// Opens the store independently of any content destination.
  static StoreHome open() => StoreHome('tencent_my_app');

  @override
  Uri get fallbackLink => website;
  @override
  PlatformType get platform => PlatformType.android;
}
