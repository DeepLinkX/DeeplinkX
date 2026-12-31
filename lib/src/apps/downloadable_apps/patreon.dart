import 'package:deeplink_x/src/core/core.dart';

/// Patreon destination. Uses the target platform’s registered handler.
final class Patreon extends ProviderDestination implements Fallbackable {
  Patreon._(Uri link)
    : super('patreon', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.patreon.android');

  /// Builds the post destination for Patreon.
  factory Patreon.openPost({required String slug, required String postId}) {
    if (!RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(slug) || !RegExp(r'^[1-9][0-9]*$').hasMatch(postId)) {
      throw ArgumentError('Invalid Patreon destination.');
    }
    return Patreon._(Uri.parse('https://www.patreon.com/posts/$slug-$postId'));
  }

  /// Builds the creator destination for Patreon.
  factory Patreon.openCreator({required String creator}) {
    if (!RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(creator)) {
      throw ArgumentError('Invalid Patreon destination.');
    }
    return Patreon._(Uri.parse('https://www.patreon.com/$creator'));
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('patreon', appleId: '1044456188', playListing: true);

  @override
  Uri get fallbackLink => website;
}
