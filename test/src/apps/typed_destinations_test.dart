import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('room and event IDs retain sigils, origin and via server in the fragment', () {
    const room = '!somewhere:example.org';
    final action = MatrixRoom.openEvent(roomId: room, eventId: r'$event:example.org', via: 'elsewhere.ca');
    expect(
      action.website.toString(),
      'https://matrix.to/#/!somewhere%3Aexample.org/%24event%3Aexample.org?via=elsewhere.ca',
    );
    expect(action.website.hasQuery, isFalse);
    expect(action.nativeLinks[PlatformType.android], action.fallbackLink);
    expect(MatrixRoom.openRoom(roomId: room).website.toString(), 'https://matrix.to/#/!somewhere%3Aexample.org');
    expect(MatrixRoom.openEvent(roomId: room, eventId: r'$abc_def').website.fragment, endsWith('/%24abc_def'));
    expect(() => MatrixRoom.openRoom(roomId: '#somewhere:example.org'), throwsArgumentError);
    expect(() => MatrixRoom.openRoom(roomId: room, via: 'one.org&via=other.org'), throwsArgumentError);
    expect(() => MatrixRoom.openEvent(roomId: room, eventId: 'missing-sigil'), throwsArgumentError);
    expect(() => MatrixRoom.openEvent(roomId: room, eventId: r'$id:bad..org'), throwsArgumentError);
  });
  test('typed actions retain destination identity and reject malformed fields', () {
    expect(
      Discord.openMessage(serverId: '123', channelId: '456', messageId: '789').website,
      Uri.parse('https://discord.com/channels/123/456/789'),
    );
    expect(() => Discord.openMessage(serverId: '../bad', channelId: '456', messageId: '789'), throwsArgumentError);
    expect(
      Discord.openChannel(serverId: '123', channelId: '456').website,
      Uri.parse('https://discord.com/channels/123/456'),
    );
    expect(() => Discord.openChannel(serverId: '../bad', channelId: '456'), throwsArgumentError);
    expect(
      MatrixRoom.openAlias(alias: 'example', server: 'matrix.org').website,
      Uri.parse('https://matrix.to/#/%23example:matrix.org'),
    );
    expect(() => MatrixRoom.openAlias(alias: '../bad', server: 'matrix.org'), throwsArgumentError);
  });
}
