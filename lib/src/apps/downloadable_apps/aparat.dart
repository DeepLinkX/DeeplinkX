import 'package:deeplink_x/src/core/core.dart';

/// Aparat destination. Uses the target platform’s registered handler.
final class Aparat extends ProviderDestination implements Fallbackable {
  Aparat._(Uri link)
    : super('aparat', link, {PlatformType.android: link, PlatformType.ios: link}, androidPackageName: 'com.aparat');

  /// Builds the video destination for Aparat.
  factory Aparat.openVideo({required String videoId}) {
    if (!RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(videoId)) {
      throw ArgumentError('Invalid Aparat destination.');
    }
    return Aparat._(Uri.parse('https://www.aparat.com/v/$videoId'));
  }

  /// Builds the channel destination for Aparat.
  factory Aparat.openChannel({required String channel}) {
    if (!RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(channel)) {
      throw ArgumentError('Invalid Aparat destination.');
    }
    return Aparat._(Uri.parse('https://www.aparat.com/$channel'));
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('aparat');

  @override
  Uri get fallbackLink => website;
}
