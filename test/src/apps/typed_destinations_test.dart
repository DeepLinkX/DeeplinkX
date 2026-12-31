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
    expect(
      DisneyPlus.openTitle(contentId: 'entity-example').website,
      Uri.parse('https://www.disneyplus.com/browse/entity-example'),
    );
    expect(() => DisneyPlus.openTitle(contentId: '../bad'), throwsArgumentError);
    expect(Bilibili.openVideo(locale: 'en', videoId: '123').website, Uri.parse('https://www.bilibili.tv/en/video/123'));
    expect(() => Bilibili.openVideo(locale: '../bad', videoId: '123'), throwsArgumentError);
  });
}
