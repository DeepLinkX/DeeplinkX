import 'package:deeplink_x/src/core/core.dart';

/// Bilibili destination. Uses the target platform’s registered handler.
final class Bilibili extends ProviderDestination implements Fallbackable {
  Bilibili._(Uri link)
    : super('bilibili', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.bstar.intl');

  /// Builds the video destination for Bilibili.
  factory Bilibili.openVideo({required String locale, required String videoId}) {
    if (!RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(locale) || !RegExp(r'^[1-9][0-9]*$').hasMatch(videoId)) {
      throw ArgumentError('Invalid Bilibili destination.');
    }
    return Bilibili._(Uri.parse('https://www.bilibili.tv/$locale/video/$videoId'));
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('bilibili', playListing: true);

  @override
  Uri get fallbackLink => website;
}
