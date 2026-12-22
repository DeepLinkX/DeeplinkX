import 'package:deeplink_x/src/core/core.dart';

/// Signal destination. Confirm the installed edition handles the link.
final class Signal extends ProviderDestination implements Fallbackable {
  Signal._(Uri link)
    : super('signal', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'org.thoughtcrime.securesms');

  /// Accept an opaque Signal group or contact link.
  factory Signal.openLink({required Uri link}) {
    if (!link.isScheme('https') ||
        link.hasPort ||
        link.userInfo.isNotEmpty ||
        !const {'signal.group', 'signal.me'}.contains(link.host) ||
        link.path != '/' ||
        link.fragment.isEmpty) {
      throw ArgumentError('Expected an issued Signal link.');
    }
    return Signal._(link);
  }

  @override
  Uri get fallbackLink => website;
}
