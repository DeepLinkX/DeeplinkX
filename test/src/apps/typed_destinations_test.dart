import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('unlisted access data stays with the intended video and out of diagnostics', () {
    const secret = 'privateExample';
    final issued = Uri.parse('https://vimeo.com/123/$secret?share=copy#t=21s');
    final video = Vimeo.openUnlistedVideo(link: issued);
    expect(video.website, same(issued));
    expect(video.fallbackLink, same(issued));
    expect(video.toString(), isNot(contains(secret)));
    expect(Vimeo.openVideo(videoId: '123').website.hasFragment, isFalse);
    for (final link in [
      'https://vimeo.com/123',
      'https://vimeo.com.evil.example/123/$secret',
      'https://vimeo.com/123/$secret/more',
      'https://name@vimeo.com/123/$secret',
    ]) {
      expect(
        () => Vimeo.openUnlistedVideo(link: Uri.parse(link)),
        throwsA(isA<ArgumentError>().having((error) => error.toString(), 'message', isNot(contains(secret)))),
      );
    }
  });
  test('typed actions retain destination identity and reject malformed fields', () {
    expect(
      Vimeo.openVideo(videoId: '123456', offset: const Duration(seconds: 15)).website,
      Uri.parse('https://vimeo.com/123456#t=15s'),
    );
    expect(() => Vimeo.openVideo(videoId: '../bad', offset: const Duration(seconds: 15)), throwsArgumentError);
    expect(() => Vimeo.openVideo(videoId: '123456', offset: const Duration(milliseconds: 1)), throwsArgumentError);
    expect(Twitch.openChannel(channel: 'example').website, Uri.parse('https://www.twitch.tv/example'));
    expect(() => Twitch.openChannel(channel: '../bad'), throwsArgumentError);
    expect(Twitch.openVideo(videoId: '97').website, Uri.parse('https://www.twitch.tv/videos/97'));
    expect(() => Twitch.openVideo(videoId: '../bad'), throwsArgumentError);
  });
}
