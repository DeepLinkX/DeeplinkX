import 'package:deeplink_x/src/core/core.dart';

/// Behance destination. Uses the target platform’s registered handler.
final class Behance extends ProviderDestination implements Fallbackable {
  Behance._(Uri link)
    : super('behance', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'com.behance.behance');

  /// Builds the project destination for Behance.
  factory Behance.openProject({required String projectId, required String title}) {
    if (!RegExp(r'^[1-9][0-9]*$').hasMatch(projectId) || !RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(title)) {
      throw ArgumentError('Invalid Behance destination.');
    }
    return Behance._(Uri.parse('https://www.behance.net/gallery/$projectId/$title'));
  }

  /// Builds the creator destination for Behance.
  factory Behance.openCreator({required String creator}) {
    if (!RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(creator)) {
      throw ArgumentError('Invalid Behance destination.');
    }
    return Behance._(Uri.parse('https://www.behance.net/$creator'));
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('behance', appleId: '489667151', playListing: true);

  @override
  Uri get fallbackLink => website;
}
