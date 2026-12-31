import 'package:deeplink_x/src/core/core.dart';

/// JitsiMeet destination. Uses the target platform’s registered handler.
final class JitsiMeet extends ProviderDestination implements Fallbackable {
  JitsiMeet._(Uri link)
    : super('jitsi_meet', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'org.jitsi.meet');

  /// Builds the room destination for JitsiMeet.
  factory JitsiMeet.openRoom({required Uri instance, required String room}) {
    if (!instance.isScheme('https') ||
        instance.host.isEmpty ||
        instance.userInfo.isNotEmpty ||
        instance.hasPort ||
        instance.hasQuery ||
        instance.hasFragment ||
        instance.path.isNotEmpty ||
        !RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(room)) {
      throw ArgumentError('Invalid JitsiMeet destination.');
    }
    return JitsiMeet._(Uri.parse('https://${instance.host}/$room'));
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('jitsi_meet', appleId: '1165103905', playListing: true);

  @override
  Uri get fallbackLink => website;
}
