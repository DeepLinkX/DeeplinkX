import 'package:deeplink_x/src/core/core.dart';
import 'package:deeplink_x/src/utils/android_application_id.dart';

/// AmazonAppstore destination. Uses the target platform’s registered handler.
final class AmazonAppstore extends ProviderDestination implements Fallbackable, StoreOpenAppPageAction {
  AmazonAppstore._(Uri link)
    : super('amazon_appstore', link, {
        PlatformType.android: Uri.parse('amzn://apps/android?p=${link.queryParameters.values.single}'),
      }, androidPackageName: 'com.amazon.venezia');

  /// Build a destination for a validated identifier.
  factory AmazonAppstore.openAppPage({required String packageName}) {
    if (!isAndroidApplicationId(packageName)) {
      throw ArgumentError('Invalid packageName.');
    }
    return AmazonAppstore._(Uri.parse('https://www.amazon.com/gp/mas/dl/android?p=$packageName'));
  }

  /// Opens the store independently of any content destination.
  static StoreHome open() => StoreHome('amazon_appstore');

  @override
  Uri get fallbackLink => website;
  @override
  PlatformType get platform => PlatformType.android;
}
