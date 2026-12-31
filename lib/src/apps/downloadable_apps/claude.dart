import 'package:deeplink_x/src/core/core.dart';

/// Claude destination. Uses the target platform’s registered handler.
final class Claude extends ProviderDestination implements Fallbackable {
  Claude._(Uri link)
    : super('claude', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.anthropic.claude');

  /// Builds the shared conversation destination for Claude.
  factory Claude.openSharedConversation({required String shareId}) {
    if (!RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(shareId)) {
      throw ArgumentError('Invalid Claude destination.');
    }
    return Claude._(Uri.parse('https://claude.ai/share/$shareId'));
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('claude', appleId: '6473753684', playListing: true);

  @override
  Uri get fallbackLink => website;
}
