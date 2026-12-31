import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Local artwork keyed by the same identifiers used by the setup CLI.
const providerAssets = <String, String>{
  'twitch': 'assets/twitch.jpg',
  'vimeo': 'assets/vimeo.jpg',
};

/// Media workflows with editable inputs.
final providerSpecs = <AppSpec>[
  AppSpec(
    id: 'twitch',
    name: 'Twitch',
    assetName: providerAssets['twitch']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Twitch.open()',
        buttonLabel: 'Open Twitch',
        runner: OpenAppRunner(Twitch.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open channel',
        apiLabel: 'Twitch.openChannel(channel)',
        buttonLabel: 'Open channel',
        fields: const [ActionField(key: 'channel', label: 'Channel', defaultValue: 'example')],
        runner: AppActionRunner((v) => Twitch.openChannel(channel: v.value('channel'))),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open video',
        apiLabel: 'Twitch.openVideo(videoId)',
        buttonLabel: 'Open video',
        fields: const [ActionField(key: 'videoId', label: 'Video ID', defaultValue: '123')],
        runner: AppActionRunner((v) => Twitch.openVideo(videoId: v.value('videoId'))),
      ),
    ],
  ),
  AppSpec(
    id: 'vimeo',
    name: 'Vimeo',
    assetName: providerAssets['vimeo']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Vimeo.open()',
        buttonLabel: 'Open Vimeo',
        runner: OpenAppRunner(Vimeo.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open video',
        apiLabel: 'Vimeo.openVideo(videoId, offset)',
        buttonLabel: 'Open video',
        fields: const [
          ActionField(key: 'videoId', label: 'Video ID', defaultValue: '123'),
          ActionField(key: 'offset', label: 'Start time in seconds', defaultValue: '30', optional: true),
        ],
        runner: AppActionRunner(
          (v) => Vimeo.openVideo(
            videoId: v.value('videoId'),
            offset: v.value('offset').isEmpty ? null : Duration(seconds: int.parse(v.value('offset'))),
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open unlisted video',
        apiLabel: 'Vimeo.openUnlistedVideo(link)',
        buttonLabel: 'Open unlisted video',
        fields: const [ActionField(key: 'link', label: 'Link', defaultValue: 'https://vimeo.com/123/abcdef1234')],
        runner: AppActionRunner((v) => Vimeo.openUnlistedVideo(link: Uri.parse(v.value('link')))),
      ),
    ],
  ),
];
