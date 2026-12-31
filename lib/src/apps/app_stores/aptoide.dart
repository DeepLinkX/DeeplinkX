import 'package:deeplink_x/src/core/core.dart';

/// Aptoide destination. Uses the target platform’s registered handler.
final class Aptoide extends ProviderDestination implements Fallbackable, StoreOpenAppPageAction {
  Aptoide._(Uri link) : super('aptoide', link, {PlatformType.android: link}, androidPackageName: 'cm.aptoide.pt');

  /// Builds the app page destination for Aptoide.
  factory Aptoide.openAppPage({required String slug, required String language}) {
    if (!RegExp(r'^[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?$').hasMatch(slug) ||
        !RegExp(r'^[a-z]{2}$').hasMatch(language)) {
      throw ArgumentError('Invalid Aptoide destination.');
    }
    return Aptoide._(Uri.parse('https://$slug.$language.aptoide.com/app'));
  }

  /// Opens the store independently of any content destination.
  static StoreHome open() => StoreHome('aptoide');

  @override
  Uri get fallbackLink => website;
  @override
  PlatformType get platform => PlatformType.android;
}
