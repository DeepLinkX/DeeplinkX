import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('typed actions retain destination identity and reject malformed fields', () {
    expect(Filimo.openTitle(contentId: 'example').website, Uri.parse('https://www.filimo.com/m/example'));
    expect(() => Filimo.openTitle(contentId: '../bad'), throwsArgumentError);
    expect(Aparat.openVideo(videoId: 'example').website, Uri.parse('https://www.aparat.com/v/example'));
    expect(() => Aparat.openVideo(videoId: '../bad'), throwsArgumentError);
    expect(Aparat.openChannel(channel: 'example').website, Uri.parse('https://www.aparat.com/example'));
    expect(() => Aparat.openChannel(channel: '../bad'), throwsArgumentError);
  });
}
