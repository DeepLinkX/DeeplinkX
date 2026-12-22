import 'package:deeplink_x/src/core/core.dart';

/// Rubika destination. Confirm the installed edition handles the link.
final class Rubika extends ProviderDestination implements Fallbackable {
  Rubika._(Uri link)
    : super('rubika', link, {PlatformType.android: link, PlatformType.ios: link}, androidPackageName: 'app.rbmain.a');

  /// Opens an existing Rubika link without creating a share or changing access.
  factory Rubika.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !const {'rubika.ir'}.contains(link.host) ||
        link.pathSegments.where((part) => part.isNotEmpty).isEmpty) {
      throw ArgumentError('Expected an HTTPS Rubika destination.');
    }
    return Rubika._(link);
  }

  @override
  Uri get fallbackLink => website;
}
