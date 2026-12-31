import 'package:deeplink_x/src/core/core.dart';

/// Filimo destination. Uses the target platform’s registered handler.
final class Filimo extends ProviderDestination implements Fallbackable {
  Filimo._(Uri link)
    : super('filimo', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.aparat.filimo');

  /// Builds the title destination for Filimo.
  factory Filimo.openTitle({required String contentId}) {
    if (!RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(contentId)) {
      throw ArgumentError('Invalid Filimo destination.');
    }
    return Filimo._(Uri.parse('https://www.filimo.com/m/$contentId'));
  }

  /// Opens a specific episode by its own Filimo media ID, without requesting playback.
  factory Filimo.openEpisode({required String episodeId}) => Filimo.openTitle(contentId: episodeId);

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('filimo');

  @override
  Uri get fallbackLink => website;
}
