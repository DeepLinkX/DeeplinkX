import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('show aliases, omitted position and explicit zero stay distinct', () {
    expect(PocketCasts.openShow(shareId: 'example').website.toString(), 'https://pca.st/example');
    expect(() => PocketCasts.openShow(shareId: 'episode'), throwsArgumentError);
    expect(() => PocketCasts.openShow(shareId: 'a/b'), throwsArgumentError);
    expect(PocketCasts.openEpisode(episodeId: 'id').website.hasQuery, isFalse);
    expect(PocketCasts.openEpisode(episodeId: 'id', offset: Duration.zero).website.query, 't=0');
    expect(() => PocketCasts.openEpisode(episodeId: 'id', offset: const Duration(seconds: -1)), throwsArgumentError);
  });
  test('typed actions retain destination identity and reject malformed fields', () {
    expect(
      ApplePodcasts.openEpisode(storefront: 'us', slug: 'example', showId: '123', episodeId: '456').website,
      Uri.parse('https://podcasts.apple.com/us/podcast/example/id123?i=456'),
    );
    expect(
      () => ApplePodcasts.openEpisode(storefront: '../bad', slug: 'example', showId: '123', episodeId: '456'),
      throwsArgumentError,
    );
    expect(
      ApplePodcasts.openShow(storefront: 'us', slug: 'example', showId: '123').website,
      Uri.parse('https://podcasts.apple.com/us/podcast/example/id123'),
    );
    expect(() => ApplePodcasts.openShow(storefront: '../bad', slug: 'example', showId: '123'), throwsArgumentError);
    expect(
      PocketCasts.openEpisode(episodeId: 'example', offset: const Duration(seconds: 30)).website,
      Uri.parse('https://pca.st/episode/example?t=30'),
    );
    expect(
      () => PocketCasts.openEpisode(episodeId: '../bad', offset: const Duration(seconds: 30)),
      throwsArgumentError,
    );
    expect(
      () => PocketCasts.openEpisode(episodeId: 'example', offset: const Duration(milliseconds: 1)),
      throwsArgumentError,
    );
  });
}
