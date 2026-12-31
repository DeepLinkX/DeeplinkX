import 'package:deeplink_x/src/core/core.dart';

/// ForeFlightRoute destination. Uses the target platform’s registered handler.
final class ForeFlightRoute extends ProviderDestination {
  ForeFlightRoute._(Uri link) : super('fore_flight_route', link, {PlatformType.ios: link});

  /// Preview a route from ICAO identifiers and intermediate fixes.
  factory ForeFlightRoute.preview({required String departure, required String arrival, List<String> via = const []}) {
    final airport = RegExp(r'^[A-Z]{4}$');
    if (!airport.hasMatch(departure) ||
        !airport.hasMatch(arrival) ||
        via.any((v) => !RegExp(r'^[A-Z0-9]{2,8}$').hasMatch(v))) {
      throw ArgumentError('Invalid ICAO code or waypoint.');
    }
    return ForeFlightRoute._(
      Uri(
        scheme: 'foreflightmobile',
        host: 'maps',
        path: '/search',
        queryParameters: {
          'q': [departure, ...via, arrival].join(' '),
        },
      ),
    );
  }

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('fore_flight_route', appleId: '333252638');
}
