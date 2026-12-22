import 'package:deeplink_x/src/core/core.dart';

/// IndusAppstore destination. Confirm the installed edition handles the link.
final class IndusAppstore extends ProviderDestination implements Fallbackable, StoreOpenAppPageAction {
  IndusAppstore._(Uri link)
    : super('indus_appstore', link, {PlatformType.android: link}, androidPackageName: 'com.indus.appstore');

  /// Opens an existing IndusAppstore link without creating a share or changing access.
  factory IndusAppstore.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'www.indusappstore.com'}.contains(link.host) ||
        !RegExp(r'^/apps/[^/]+/[^/]+/[^/]+/?$').hasMatch(link.path)) {
      throw ArgumentError('Expected an HTTPS IndusAppstore destination.');
    }
    return IndusAppstore._(link);
  }

  @override
  Uri get fallbackLink => website;
  @override
  PlatformType get platform => PlatformType.android;
}
