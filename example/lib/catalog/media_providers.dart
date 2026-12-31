import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Local artwork keyed by the same identifiers used by the setup CLI.
const providerAssets = <String, String>{
  'peer_tube': 'assets/peer_tube.png',
  'sound_cloud': 'assets/sound_cloud.jpg',
};

/// Media workflows with editable inputs.
final providerSpecs = <AppSpec>[
  AppSpec(
    id: 'peer_tube',
    name: 'PeerTube',
    assetName: providerAssets['peer_tube']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'PeerTube.open()',
        buttonLabel: 'Open PeerTube',
        runner: OpenAppRunner(PeerTube.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open video',
        apiLabel: 'PeerTube.openVideo(instance, videoId)',
        buttonLabel: 'Open video',
        fields: const [
          ActionField(key: 'instance', label: 'Instance', defaultValue: 'https://peertube.tv'),
          ActionField(key: 'videoId', label: 'Video ID', defaultValue: '123'),
        ],
        runner: AppActionRunner(
          (v) => PeerTube.openVideo(instance: Uri.parse(v.value('instance')), videoId: v.value('videoId')),
        ),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open playlist',
        apiLabel: 'PeerTube.openPlaylist(instance, playlistId)',
        buttonLabel: 'Open playlist',
        fields: const [
          ActionField(key: 'instance', label: 'Instance', defaultValue: 'https://peertube.tv'),
          ActionField(key: 'playlistId', label: 'Playlist ID', defaultValue: '123'),
        ],
        runner: AppActionRunner(
          (v) => PeerTube.openPlaylist(instance: Uri.parse(v.value('instance')), playlistId: v.value('playlistId')),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'sound_cloud',
    name: 'SoundCloud',
    assetName: providerAssets['sound_cloud']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'SoundCloud.open()',
        buttonLabel: 'Open SoundCloud',
        runner: OpenAppRunner(SoundCloud.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open track',
        apiLabel: 'SoundCloud.openTrack(creator, track)',
        buttonLabel: 'Open track',
        fields: const [
          ActionField(key: 'creator', label: 'Creator', defaultValue: 'example'),
          ActionField(key: 'track', label: 'Track', defaultValue: 'example'),
        ],
        runner: AppActionRunner((v) => SoundCloud.openTrack(creator: v.value('creator'), track: v.value('track'))),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open playlist',
        apiLabel: 'SoundCloud.openPlaylist(creator, playlist)',
        buttonLabel: 'Open playlist',
        fields: const [
          ActionField(key: 'creator', label: 'Creator', defaultValue: 'example'),
          ActionField(key: 'playlist', label: 'Playlist', defaultValue: 'example'),
        ],
        runner: AppActionRunner(
          (v) => SoundCloud.openPlaylist(creator: v.value('creator'), playlist: v.value('playlist')),
        ),
      ),
    ],
  ),
];
