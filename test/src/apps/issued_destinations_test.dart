import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('GaiaGps.openTrack preserves issued fields and rejects other destinations', () {
    final uri = Uri.parse('https://www.gaiagps.com/public/track123/').replace(
      queryParameters: {
        'label': 'سلام + blue',
        'key': ['1', '2'],
      },
      fragment: 'selection',
    );
    final action = GaiaGps.openTrack(link: uri);
    expect(action.website, uri);
    expect(action.nativeLinks.values, everyElement(uri));
    expect(DeeplinkX().webLink(action), uri);
    for (final bad in [
      uri.replace(scheme: 'http'),
      uri.replace(host: 'other.example'),
      uri.replace(userInfo: 'other'),
      uri.replace(port: 8443),
      uri.replace(path: '/checkout'),
      uri.replace(path: '/public/track123/%2F'),
    ]) {
      expect(() => GaiaGps.openTrack(link: bad), throwsArgumentError);
    }
  });
  test('GaiaGps.openWaypoint preserves issued fields and rejects other destinations', () {
    final uri = Uri.parse('https://www.gaiagps.com/public/point456/').replace(
      queryParameters: {
        'label': 'سلام + blue',
        'key': ['1', '2'],
      },
      fragment: 'selection',
    );
    final action = GaiaGps.openWaypoint(link: uri);
    expect(action.website, uri);
    expect(action.nativeLinks.values, everyElement(uri));
    expect(DeeplinkX().webLink(action), uri);
    for (final bad in [
      uri.replace(scheme: 'http'),
      uri.replace(host: 'other.example'),
      uri.replace(userInfo: 'other'),
      uri.replace(port: 8443),
      uri.replace(path: '/checkout'),
      uri.replace(path: '/public/point456/%2F'),
    ]) {
      expect(() => GaiaGps.openWaypoint(link: bad), throwsArgumentError);
    }
  });
}
