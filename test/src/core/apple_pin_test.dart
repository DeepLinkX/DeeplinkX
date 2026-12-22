import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('named pin preserves text and validates the coordinate', () {
    const point = Coordinate(latitude: 12, longitude: -34);
    final pin = AppleMaps.openPlace(coordinate: point, name: 'A & B');
    expect(pin.universalLink.queryParameters, {'coordinate': '12.0,-34.0', 'name': 'A & B'});
    expect(pin.fallbackLink, pin.universalLink);
    expect(DeeplinkX(platformType: PlatformType.ios).preview(pin), [DeeplinkRoute.universalLink, DeeplinkRoute.web]);
    expect(() => AppleMaps.openPlace(coordinate: point, name: ' '), throwsArgumentError);
    expect(
      () => AppleMaps.openPlace(coordinate: const Coordinate(latitude: 0, longitude: 181), name: 'Home'),
      throwsArgumentError,
    );
  });
}
