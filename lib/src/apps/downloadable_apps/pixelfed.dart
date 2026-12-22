import 'package:deeplink_x/src/core/core.dart';

/// Pixelfed destination. Confirm the installed edition handles the link.
final class Pixelfed extends ProviderDestination implements Fallbackable {
  Pixelfed._(Uri link)
    : super('pixelfed', link, {PlatformType.android: link, PlatformType.ios: link}, androidPackageName: 'com.pixelfed');

  /// Opens an existing Pixelfed link without creating a share or changing access.
  factory Pixelfed.openLink({required Uri instance, required Uri link}) {
    if (!link.isScheme('https') ||
        link.host.isEmpty ||
        link.userInfo.isNotEmpty ||
        link.hasPort ||
        !instance.isScheme('https') ||
        instance.host.isEmpty ||
        instance.userInfo.isNotEmpty ||
        instance.hasQuery ||
        instance.hasFragment ||
        link.origin != instance.origin ||
        instance.pathSegments.isNotEmpty ||
        link.pathSegments.where((part) => part.isNotEmpty).isEmpty) {
      throw ArgumentError('Expected an HTTPS Pixelfed destination.');
    }
    return Pixelfed._(link);
  }

  @override
  Uri get fallbackLink => website;
}
