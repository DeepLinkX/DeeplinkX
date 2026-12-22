import 'package:deeplink_x/src/core/core.dart';

/// FDroid destination. Confirm the installed edition handles the link.
final class FDroid extends ProviderDestination implements Fallbackable, StoreOpenAppPageAction {
  FDroid._(Uri link) : super('fdroid', link, {PlatformType.android: link}, androidPackageName: 'org.fdroid.fdroid');

  /// Build a destination for a validated identifier.
  factory FDroid.openAppPage({required String packageName}) {
    if (!RegExp(r'^[A-Za-z][A-Za-z0-9_]*(?:[.][A-Za-z0-9_]+)+$').hasMatch(packageName) ||
        packageName == '.' ||
        packageName == '..') {
      throw ArgumentError('Invalid packageName.');
    }
    return FDroid._(Uri.parse('https://f-droid.org/packages/$packageName'));
  }

  @override
  Uri get fallbackLink => website;
  @override
  PlatformType get platform => PlatformType.android;
}
