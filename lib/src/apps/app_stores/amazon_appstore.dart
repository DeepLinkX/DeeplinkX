import 'package:deeplink_x/src/core/core.dart';

/// AmazonAppstore destination. Confirm the installed edition handles the link.
final class AmazonAppstore extends ProviderDestination implements Fallbackable, StoreOpenAppPageAction {
  AmazonAppstore._(Uri link)
    : super('amazon_appstore', link, {
        PlatformType.android: Uri.parse('amzn://apps/android?p=${link.queryParameters.values.single}'),
      }, androidPackageName: 'com.amazon.venezia');

  /// Build a destination for a validated identifier.
  factory AmazonAppstore.openAppPage({required String packageName}) {
    if (!RegExp(r'^[A-Za-z][A-Za-z0-9_]*(?:[.][A-Za-z0-9_]+)+$').hasMatch(packageName) ||
        packageName == '.' ||
        packageName == '..') {
      throw ArgumentError('Invalid packageName.');
    }
    return AmazonAppstore._(Uri.parse('https://www.amazon.com/gp/mas/dl/android?p=$packageName'));
  }

  @override
  Uri get fallbackLink => website;
  @override
  PlatformType get platform => PlatformType.android;
}
