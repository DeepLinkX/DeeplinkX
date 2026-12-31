import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Filimo uses the episode media ID', () {
    expect(Filimo.openEpisode(episodeId: 'nksv6').website, Uri.parse('https://www.filimo.com/m/nksv6'));
    expect(() => Filimo.openEpisode(episodeId: '../episode'), throwsArgumentError);
  });
}
