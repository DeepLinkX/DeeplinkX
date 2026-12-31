import 'package:deeplink_x/src/core/core.dart';

/// Notion destination. Uses the target platform’s registered handler.
final class Notion extends ProviderDestination implements Fallbackable {
  Notion._(Uri link)
    : super('notion', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
        PlatformType.macos: link.replace(scheme: 'notion'),
        PlatformType.windows: link.replace(scheme: 'notion'),
      }, androidPackageName: 'notion.id');

  /// Builds the block destination for Notion.
  factory Notion.openBlock({required String title, required String pageId, required String blockId}) {
    if (!RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(title) ||
        !RegExp(r'^[0-9A-Fa-f]{32}$').hasMatch(pageId) ||
        !RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(blockId)) {
      throw ArgumentError('Invalid Notion destination.');
    }
    return Notion._(Uri.parse('https://www.notion.so/$title-$pageId#$blockId'));
  }

  /// Builds the page destination for Notion.
  factory Notion.openPage({required String pageId}) {
    if (!RegExp(r'^[0-9A-Fa-f]{32}$').hasMatch(pageId)) {
      throw ArgumentError('Invalid Notion destination.');
    }
    return Notion._(Uri.parse('https://www.notion.so/$pageId'));
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('notion', appleId: '1232780281', playListing: true);

  @override
  Uri get fallbackLink => website;
}
