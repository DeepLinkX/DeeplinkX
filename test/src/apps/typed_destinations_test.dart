import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('typed actions retain destination identity and reject malformed fields', () {
    expect(YouTubeMusic.openTrack(trackId: 'example').website, Uri.parse('https://music.youtube.com/watch?v=example'));
    expect(() => YouTubeMusic.openTrack(trackId: '../bad'), throwsArgumentError);
    expect(
      YouTubeMusic.openPlaylist(playlistId: 'example').website,
      Uri.parse('https://music.youtube.com/playlist?list=example'),
    );
    expect(() => YouTubeMusic.openPlaylist(playlistId: '../bad'), throwsArgumentError);
    expect(
      AppleMusic.openTrack(storefront: 'us', slug: 'example', albumId: '123', trackId: '456').website,
      Uri.parse('https://music.apple.com/us/album/example/123?i=456'),
    );
    expect(
      () => AppleMusic.openTrack(storefront: '../bad', slug: 'example', albumId: '123', trackId: '456'),
      throwsArgumentError,
    );
    expect(
      AppleMusic.openAlbum(storefront: 'us', slug: 'example', albumId: '123').website,
      Uri.parse('https://music.apple.com/us/album/example/123'),
    );
    expect(() => AppleMusic.openAlbum(storefront: '../bad', slug: 'example', albumId: '123'), throwsArgumentError);
    expect(
      AppleMusic.openPlaylist(storefront: 'us', slug: 'example', playlistId: 'pl.example').website,
      Uri.parse('https://music.apple.com/us/playlist/example/pl.example'),
    );
    expect(
      () => AppleMusic.openPlaylist(storefront: '../bad', slug: 'example', playlistId: 'pl.example'),
      throwsArgumentError,
    );
    expect(
      Spotify.openTrack(trackId: '0123456789012345678901').website,
      Uri.parse('https://open.spotify.com/track/0123456789012345678901'),
    );
    expect(() => Spotify.openTrack(trackId: '../bad'), throwsArgumentError);
    expect(
      Spotify.openAlbum(albumId: '0123456789012345678901').website,
      Uri.parse('https://open.spotify.com/album/0123456789012345678901'),
    );
    expect(() => Spotify.openAlbum(albumId: '../bad'), throwsArgumentError);
    expect(
      Spotify.openPlaylist(playlistId: '0123456789012345678901').website,
      Uri.parse('https://open.spotify.com/playlist/0123456789012345678901'),
    );
    expect(() => Spotify.openPlaylist(playlistId: '../bad'), throwsArgumentError);
  });
}
