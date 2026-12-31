import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Local artwork keyed by the same identifiers used by the setup CLI.
const providerAssets = <String, String>{
  'aparat': 'assets/aparat.png',
  'filimo': 'assets/filimo.png',
};

/// Media workflows with editable inputs.
final providerSpecs = <AppSpec>[
  AppSpec(
    id: 'aparat',
    name: 'Aparat',
    assetName: providerAssets['aparat']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Aparat.open()',
        buttonLabel: 'Open Aparat',
        runner: OpenAppRunner(Aparat.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open video',
        apiLabel: 'Aparat.openVideo(videoId)',
        buttonLabel: 'Open video',
        fields: const [ActionField(key: 'videoId', label: 'Video ID', defaultValue: '123')],
        runner: AppActionRunner((v) => Aparat.openVideo(videoId: v.value('videoId'))),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open channel',
        apiLabel: 'Aparat.openChannel(channel)',
        buttonLabel: 'Open channel',
        fields: const [ActionField(key: 'channel', label: 'Channel', defaultValue: 'example')],
        runner: AppActionRunner((v) => Aparat.openChannel(channel: v.value('channel'))),
      ),
    ],
  ),
  AppSpec(
    id: 'filimo',
    name: 'Filimo',
    assetName: providerAssets['filimo']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Filimo.open()',
        buttonLabel: 'Open Filimo',
        runner: OpenAppRunner(Filimo.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open title',
        apiLabel: 'Filimo.openTitle(contentId)',
        buttonLabel: 'Open title',
        fields: const [ActionField(key: 'contentId', label: 'Content ID', defaultValue: '123')],
        runner: AppActionRunner((v) => Filimo.openTitle(contentId: v.value('contentId'))),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open episode',
        apiLabel: 'Filimo.openEpisode(episodeId)',
        buttonLabel: 'Open episode',
        fields: const [ActionField(key: 'episodeId', label: 'Episode ID', defaultValue: '123')],
        runner: AppActionRunner((v) => Filimo.openEpisode(episodeId: v.value('episodeId'))),
      ),
    ],
  ),
];
