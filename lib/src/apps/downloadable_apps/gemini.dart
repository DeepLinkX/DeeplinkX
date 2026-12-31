import 'package:deeplink_x/src/core/core.dart';

/// Gemini destination. Uses the target platform’s registered handler.
final class Gemini extends ProviderDestination implements Fallbackable {
  Gemini._(Uri link)
    : super('gemini', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.google.android.apps.bard');

  /// Builds the shared conversation destination for Gemini.
  factory Gemini.openSharedConversation({required String shareId}) {
    if (!RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(shareId)) {
      throw ArgumentError('Invalid Gemini destination.');
    }
    return Gemini._(Uri.parse('https://gemini.google.com/share/$shareId'));
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('gemini', appleId: '6477489729', playListing: true);

  @override
  Uri get fallbackLink => website;
}
