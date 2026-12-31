import 'package:deeplink_x/src/core/core.dart';

/// Medium destination. Uses the target platform’s registered handler.
final class Medium extends ProviderDestination implements Fallbackable {
  Medium._(Uri link)
    : super('medium', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.medium.reader');

  /// Builds the profile destination for Medium.
  factory Medium.openProfile({required String username}) {
    if (!RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(username)) {
      throw ArgumentError('Invalid Medium destination.');
    }
    return Medium._(Uri.parse('https://medium.com/@$username'));
  }

  /// Builds the story destination for Medium.
  factory Medium.openStory({required String publication, required String story}) {
    if (!RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(publication) || !RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(story)) {
      throw ArgumentError('Invalid Medium destination.');
    }
    return Medium._(Uri.parse('https://medium.com/$publication/$story'));
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('medium', appleId: '828256236', playListing: true);

  @override
  Uri get fallbackLink => website;
}
