import 'package:deeplink_x/src/core/core.dart';

/// Signal destination. Uses the target platform’s registered handler.
final class Signal extends ProviderDestination implements Fallbackable {
  Signal._(Uri link)
    : super('signal', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'org.thoughtcrime.securesms');

  /// Opens a provider-issued group invitation without joining automatically.
  factory Signal.openGroupInvite({required Uri link}) => Signal._issued(link, 'signal.group');

  /// Opens a provider-issued contact link.
  factory Signal.openContact({required Uri link}) => Signal._issued(link, 'signal.me');

  factory Signal._issued(Uri link, String host) {
    if (!link.isScheme('https') ||
        link.hasPort ||
        link.userInfo.isNotEmpty ||
        link.host != host ||
        link.hasQuery ||
        link.path != '/' ||
        link.fragment.isEmpty) {
      throw ArgumentError('Expected an issued Signal link.');
    }
    return Signal._(link);
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('signal', appleId: '874139669', playListing: true);

  @override
  Uri get fallbackLink => website;
}
