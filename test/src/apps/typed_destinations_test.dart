import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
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
