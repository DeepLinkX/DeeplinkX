import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Digikala.openProductVariant preserves issued fields and rejects other destinations', () {
    final uri = Uri.parse('https://www.digikala.com/product/dkp-3/دوربین').replace(
      queryParameters: {
        'label': 'سلام + blue',
        'key': ['1', '2'],
      },
      fragment: 'selection',
    );
    final action = Digikala.openProductVariant(link: uri);
    expect(action.website, uri);
    expect(action.nativeLinks.values, everyElement(uri));
    expect(DeeplinkX().webLink(action), uri);
    for (final bad in [
      uri.replace(scheme: 'http'),
      uri.replace(host: 'other.example'),
      uri.replace(userInfo: 'other'),
      uri.replace(port: 8443),
      uri.replace(path: '/checkout'),
      uri.replace(path: '/product/dkp-3/دوربین/%2F'),
    ]) {
      expect(() => Digikala.openProductVariant(link: bad), throwsArgumentError);
    }
  });
  test('Torob.openComparison preserves issued fields and rejects other destinations', () {
    final uri = Uri.parse('https://torob.com/p/example/مدل').replace(
      queryParameters: {
        'label': 'سلام + blue',
        'key': ['1', '2'],
      },
      fragment: 'selection',
    );
    final action = Torob.openComparison(link: uri);
    expect(action.website, uri);
    expect(action.nativeLinks.values, everyElement(uri));
    expect(DeeplinkX().webLink(action), uri);
    for (final bad in [
      uri.replace(scheme: 'http'),
      uri.replace(host: 'other.example'),
      uri.replace(userInfo: 'other'),
      uri.replace(port: 8443),
      uri.replace(path: '/checkout'),
      uri.replace(path: '/p/example/مدل/%2F'),
    ]) {
      expect(() => Torob.openComparison(link: bad), throwsArgumentError);
    }
  });
}
