import 'package:deeplink_x/src/core/core.dart';

/// JitsiMeet destination. Confirm the installed edition handles the link.
final class JitsiMeet extends ProviderDestination implements Fallbackable {
  JitsiMeet._(Uri link)
    : super('jitsi_meet', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'org.jitsi.meet');

  /// Opens an existing JitsiMeet link without creating a share or changing access.
  factory JitsiMeet.openLink({required Uri instance, required Uri link}) {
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
      throw ArgumentError('Expected an HTTPS JitsiMeet destination.');
    }
    return JitsiMeet._(link);
  }

  @override
  Uri get fallbackLink => website;
}
