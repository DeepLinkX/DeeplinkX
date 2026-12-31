import 'package:deeplink_x/src/core/core.dart';

/// Webex destination. Uses the target platform’s registered handler.
final class Webex extends ProviderDestination implements Fallbackable {
  Webex._(Uri link)
    : super('webex', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.cisco.wx2.android');

  /// Builds the room destination for Webex.
  factory Webex.openRoom({required String tenant, required String room}) {
    if (!RegExp(r'^[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?$').hasMatch(tenant) ||
        !RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(room)) {
      throw ArgumentError('Invalid Webex destination.');
    }
    return Webex._(Uri.parse('https://$tenant.webex.com/meet/$room'));
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('webex', appleId: '833967564', playListing: true);

  @override
  Uri get fallbackLink => website;
}
