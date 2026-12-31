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

  @override
  Uri get fallbackLink => website;
}
