import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('playlists retain the server and never become a video', () {
    final origin = Uri.parse('https://video.example/');
    expect(
      PeerTube.openPlaylist(instance: origin, playlistId: 'ab-CD_1').website.toString(),
      'https://video.example/w/p/ab-CD_1',
    );
    expect(() => PeerTube.openPlaylist(instance: origin, playlistId: '../ab'), throwsArgumentError);
    expect(
      () => PeerTube.openPlaylist(instance: Uri.parse('https://video.example/#data'), playlistId: '123'),
      throwsArgumentError,
    );
  });
  test('typed actions retain destination identity and reject malformed fields', () {
    expect(
      PeerTube.openVideo(instance: Uri.https('peertube.tv'), videoId: 'example').website,
      Uri.parse('https://peertube.tv/w/example'),
    );
    expect(() => PeerTube.openVideo(instance: Uri.https('peertube.tv'), videoId: '../bad'), throwsArgumentError);
    expect(
      () => PeerTube.openVideo(instance: Uri.parse('https://user@other.example/path'), videoId: 'example'),
      throwsArgumentError,
    );
    expect(
      SoundCloud.openTrack(creator: 'example', track: 'track').website,
      Uri.parse('https://soundcloud.com/example/track'),
    );
    expect(() => SoundCloud.openTrack(creator: '../bad', track: 'track'), throwsArgumentError);
    expect(
      SoundCloud.openPlaylist(creator: 'example', playlist: 'example').website,
      Uri.parse('https://soundcloud.com/example/sets/example'),
    );
    expect(() => SoundCloud.openPlaylist(creator: '../bad', playlist: 'example'), throwsArgumentError);
  });
}
