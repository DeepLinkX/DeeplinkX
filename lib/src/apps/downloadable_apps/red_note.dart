import 'package:deeplink_x/src/core/core.dart';

/// RedNote destination. Uses the target platform’s registered handler.
final class RedNote extends ProviderDestination implements Fallbackable {
  RedNote._(Uri link)
    : super('red_note', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.xingin.xhs');

  /// Builds the note destination for RedNote.
  factory RedNote.openNote({required String noteId}) {
    if (!RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(noteId)) {
      throw ArgumentError('Invalid RedNote destination.');
    }
    return RedNote._(Uri.parse('https://www.xiaohongshu.com/explore/$noteId'));
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('red_note', appleId: '741292507', playListing: true);

  @override
  Uri get fallbackLink => website;
}
