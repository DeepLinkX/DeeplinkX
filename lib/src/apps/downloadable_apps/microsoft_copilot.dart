import 'package:deeplink_x/src/core/core.dart';

/// MicrosoftCopilot destination. Uses the target platform’s registered handler.
final class MicrosoftCopilot extends ProviderDestination implements Fallbackable {
  MicrosoftCopilot._(Uri link)
    : super('microsoft_copilot', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.microsoft.copilot');

  /// Builds the shared conversation destination for MicrosoftCopilot.
  factory MicrosoftCopilot.openSharedConversation({required String shareId}) {
    if (!RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(shareId)) {
      throw ArgumentError('Invalid MicrosoftCopilot destination.');
    }
    return MicrosoftCopilot._(Uri.parse('https://copilot.microsoft.com/shares/$shareId'));
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('microsoft_copilot', appleId: '541164041');

  @override
  Uri get fallbackLink => website;
}
