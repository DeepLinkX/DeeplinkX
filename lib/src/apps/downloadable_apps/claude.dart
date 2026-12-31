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

  @override
  Uri get fallbackLink => website;
}
