import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Local artwork keyed by the same identifiers used by the setup CLI.
const providerAssets = <String, String>{
  'discord': 'assets/discord.jpg',
  'matrix_room': 'assets/matrix_room.jpg',
};

/// Communication workflows with editable inputs.
final providerSpecs = <AppSpec>[
  AppSpec(
    id: 'discord',
    name: 'Discord',
    assetName: providerAssets['discord']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Discord.open()',
        buttonLabel: 'Open Discord',
        runner: OpenAppRunner(Discord.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open message',
        apiLabel: 'Discord.openMessage(serverId, channelId, messageId)',
        buttonLabel: 'Open message',
        fields: const [
          ActionField(key: 'serverId', label: 'Server ID', defaultValue: '123'),
          ActionField(key: 'channelId', label: 'Channel ID', defaultValue: '123'),
          ActionField(key: 'messageId', label: 'Message ID', defaultValue: '123'),
        ],
        runner: AppActionRunner(
          (v) => Discord.openMessage(
            serverId: v.value('serverId'),
            channelId: v.value('channelId'),
            messageId: v.value('messageId'),
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open channel',
        apiLabel: 'Discord.openChannel(serverId, channelId)',
        buttonLabel: 'Open channel',
        fields: const [
          ActionField(key: 'serverId', label: 'Server ID', defaultValue: '123'),
          ActionField(key: 'channelId', label: 'Channel ID', defaultValue: '123'),
        ],
        runner: AppActionRunner(
          (v) => Discord.openChannel(serverId: v.value('serverId'), channelId: v.value('channelId')),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'matrix_room',
    name: 'Matrix / Element X',
    assetName: providerAssets['matrix_room']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'MatrixRoom.open()',
        buttonLabel: 'Open Matrix / Element X',
        runner: OpenAppRunner(MatrixRoom.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open alias',
        apiLabel: 'MatrixRoom.openAlias(alias, server)',
        buttonLabel: 'Open alias',
        fields: const [
          ActionField(key: 'alias', label: 'Alias', defaultValue: 'example'),
          ActionField(key: 'server', label: 'Server', defaultValue: 'matrix.org'),
        ],
        runner: AppActionRunner((v) => MatrixRoom.openAlias(alias: v.value('alias'), server: v.value('server'))),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open room',
        apiLabel: 'MatrixRoom.openRoom(roomId, via)',
        buttonLabel: 'Open room',
        fields: const [
          ActionField(key: 'roomId', label: 'Room ID', defaultValue: '!example:matrix.org'),
          ActionField(key: 'via', label: 'Via', optional: true),
        ],
        runner: AppActionRunner((v) => MatrixRoom.openRoom(roomId: v.value('roomId'), via: v.optionalValue('via'))),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open event',
        apiLabel: 'MatrixRoom.openEvent(roomId, eventId, via)',
        buttonLabel: 'Open event',
        fields: const [
          ActionField(key: 'roomId', label: 'Room ID', defaultValue: '!example:matrix.org'),
          ActionField(key: 'eventId', label: 'Event ID', defaultValue: r'$example'),
          ActionField(key: 'via', label: 'Via', optional: true),
        ],
        runner: AppActionRunner(
          (v) =>
              MatrixRoom.openEvent(roomId: v.value('roomId'), eventId: v.value('eventId'), via: v.optionalValue('via')),
        ),
      ),
    ],
  ),
];
