import 'package:deeplink_x/src/core/core.dart';

/// TruckerPath destination. Uses the target platform’s registered handler.
final class TruckerPath extends ProviderDestination {
  TruckerPath._(Uri link)
    : super('trucker_path', link, {
        PlatformType.android: link.replace(
          queryParameters: link.queryParameters.map((k, v) => MapEntry(k.replaceFirst('addr', '_addr'), v)),
        ),
        PlatformType.ios: link,
      }, androidPackageName: 'com.sixdays.truckerpath');

  /// Opens navigation immediately. Only pass true after an explicit user choice.
  factory TruckerPath.navigate({
    required bool confirmed,
    required Coordinate destination,
    Coordinate? start,
    List<Coordinate> via = const [],
  }) {
    if (!confirmed) {
      throw ArgumentError('Navigation requires confirmation.');
    }
    final points = [?start, ...via, destination];
    if (points.any(
      (p) => !p.latitude.isFinite || !p.longitude.isFinite || p.latitude.abs() > 90 || p.longitude.abs() > 180,
    )) {
      throw ArgumentError('Invalid coordinates.');
    }
    return TruckerPath._(
      Uri(
        scheme: 'truckerpath',
        host: 'cal_route',
        queryParameters: {
          if (start != null) 'saddr': start.toString(),
          'daddr': destination.toString(),
          if (via.isNotEmpty) 'paddr': via.join('|'),
        },
      ),
    );
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('trucker_path', appleId: '782746890', playListing: true);
}
