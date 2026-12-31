import 'package:deeplink_x/src/core/core.dart';

/// DisneyPlus destination. Uses the target platform’s registered handler.
final class DisneyPlus extends ProviderDestination implements Fallbackable {
  DisneyPlus._(Uri link)
    : super('disney_plus', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.disney.disneyplus');

  /// Builds the title destination for DisneyPlus.
  factory DisneyPlus.openTitle({required String contentId}) {
    if (!RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(contentId)) {
      throw ArgumentError('Invalid DisneyPlus destination.');
    }
    return DisneyPlus._(Uri.parse('https://www.disneyplus.com/browse/$contentId'));
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('disney_plus', appleId: '1446075923', playListing: true);

  @override
  Uri get fallbackLink => website;
}
