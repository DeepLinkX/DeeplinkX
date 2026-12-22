import 'package:deeplink_x/src/core/core.dart';

/// Aptoide destination. Confirm the installed edition handles the link.
final class Aptoide extends ProviderDestination implements Fallbackable, StoreOpenAppPageAction {
  Aptoide._(Uri link) : super('aptoide', link, {PlatformType.android: link}, androidPackageName: 'cm.aptoide.pt');

  /// Opens an existing Aptoide link without creating a share or changing access.
  factory Aptoide.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !(link.host == 'aptoide.com' || link.host.endsWith('.aptoide.com')) ||
        !RegExp(r'^/app/?$').hasMatch(link.path)) {
      throw ArgumentError('Expected an HTTPS Aptoide destination.');
    }
    return Aptoide._(link);
  }

  @override
  Uri get fallbackLink => website;
  @override
  PlatformType get platform => PlatformType.android;
}
