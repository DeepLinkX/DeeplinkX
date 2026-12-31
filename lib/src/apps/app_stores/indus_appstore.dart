import 'package:deeplink_x/src/core/core.dart';
import 'package:deeplink_x/src/utils/android_application_id.dart';

/// IndusAppstore destination. Uses the target platform’s registered handler.
final class IndusAppstore extends ProviderDestination implements Fallbackable, StoreOpenAppPageAction {
  IndusAppstore._(Uri link)
    : super('indus_appstore', link, {PlatformType.android: link}, androidPackageName: 'com.indus.appstore');

  /// Builds the app page destination for IndusAppstore.
  factory IndusAppstore.openAppPage({required String category, required String slug, required String packageName}) {
    if (!RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(category) ||
        !RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(slug) ||
        !isAndroidApplicationId(packageName)) {
      throw ArgumentError('Invalid IndusAppstore destination.');
    }
    return IndusAppstore._(
      Uri.parse('https://www.indusappstore.com/apps/$category/$slug/$packageName/?id=$packageName&page=details'),
    );
  }

  /// Opens the store independently of any content destination.
  static StoreHome open() => StoreHome('indus_appstore');

  @override
  Uri get fallbackLink => website;
  @override
  PlatformType get platform => PlatformType.android;
}
