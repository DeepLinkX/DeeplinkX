import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Local artwork keyed by the same identifiers used by the setup CLI.
const providerAssets = <String, String>{
  'apple_music': 'assets/apple_music.jpg',
  'spotify': 'assets/spotify.jpg',
  'you_tube_music': 'assets/you_tube_music.jpg',
};

/// Media workflows with editable inputs.
final providerSpecs = <AppSpec>[
  AppSpec(
    id: 'apple_music',
    name: 'Apple Music',
    assetName: providerAssets['apple_music']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'AppleMusic.open()',
        buttonLabel: 'Open Apple Music',
        runner: OpenAppRunner(AppleMusic.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open track',
        apiLabel: 'AppleMusic.openTrack(storefront, slug, albumId, trackId)',
        buttonLabel: 'Open track',
        fields: const [
          ActionField(key: 'storefront', label: 'Storefront', defaultValue: 'us'),
          ActionField(key: 'slug', label: 'Slug', defaultValue: 'example'),
          ActionField(key: 'albumId', label: 'Album ID', defaultValue: '123'),
          ActionField(key: 'trackId', label: 'Track ID', defaultValue: '123'),
        ],
        runner: AppActionRunner(
          (v) => AppleMusic.openTrack(
            storefront: v.value('storefront'),
            slug: v.value('slug'),
            albumId: v.value('albumId'),
            trackId: v.value('trackId'),
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open album',
        apiLabel: 'AppleMusic.openAlbum(storefront, slug, albumId)',
        buttonLabel: 'Open album',
        fields: const [
          ActionField(key: 'storefront', label: 'Storefront', defaultValue: 'us'),
          ActionField(key: 'slug', label: 'Slug', defaultValue: 'example'),
          ActionField(key: 'albumId', label: 'Album ID', defaultValue: '123'),
        ],
        runner: AppActionRunner(
          (v) => AppleMusic.openAlbum(
            storefront: v.value('storefront'),
            slug: v.value('slug'),
            albumId: v.value('albumId'),
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open playlist',
        apiLabel: 'AppleMusic.openPlaylist(storefront, slug, playlistId)',
        buttonLabel: 'Open playlist',
        fields: const [
          ActionField(key: 'storefront', label: 'Storefront', defaultValue: 'us'),
          ActionField(key: 'slug', label: 'Slug', defaultValue: 'example'),
          ActionField(key: 'playlistId', label: 'Playlist ID', defaultValue: '123'),
        ],
        runner: AppActionRunner(
          (v) => AppleMusic.openPlaylist(
            storefront: v.value('storefront'),
            slug: v.value('slug'),
            playlistId: v.value('playlistId'),
          ),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'spotify',
    name: 'Spotify',
    assetName: providerAssets['spotify']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Spotify.open()',
        buttonLabel: 'Open Spotify',
        runner: OpenAppRunner(Spotify.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open track',
        apiLabel: 'Spotify.openTrack(trackId)',
        buttonLabel: 'Open track',
        fields: const [ActionField(key: 'trackId', label: 'Track ID', defaultValue: '0123456789012345678901')],
        runner: AppActionRunner((v) => Spotify.openTrack(trackId: v.value('trackId'))),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open album',
        apiLabel: 'Spotify.openAlbum(albumId)',
        buttonLabel: 'Open album',
        fields: const [ActionField(key: 'albumId', label: 'Album ID', defaultValue: '0123456789012345678901')],
        runner: AppActionRunner((v) => Spotify.openAlbum(albumId: v.value('albumId'))),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open playlist',
        apiLabel: 'Spotify.openPlaylist(playlistId)',
        buttonLabel: 'Open playlist',
        fields: const [ActionField(key: 'playlistId', label: 'Playlist ID', defaultValue: '0123456789012345678901')],
        runner: AppActionRunner((v) => Spotify.openPlaylist(playlistId: v.value('playlistId'))),
      ),
    ],
  ),
  AppSpec(
    id: 'you_tube_music',
    name: 'YouTube Music',
    assetName: providerAssets['you_tube_music']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'YouTubeMusic.open()',
        buttonLabel: 'Open YouTube Music',
        runner: OpenAppRunner(YouTubeMusic.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open track',
        apiLabel: 'YouTubeMusic.openTrack(trackId)',
        buttonLabel: 'Open track',
        fields: const [ActionField(key: 'trackId', label: 'Track ID', defaultValue: '123')],
        runner: AppActionRunner((v) => YouTubeMusic.openTrack(trackId: v.value('trackId'))),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open playlist',
        apiLabel: 'YouTubeMusic.openPlaylist(playlistId)',
        buttonLabel: 'Open playlist',
        fields: const [ActionField(key: 'playlistId', label: 'Playlist ID', defaultValue: '123')],
        runner: AppActionRunner((v) => YouTubeMusic.openPlaylist(playlistId: v.value('playlistId'))),
      ),
    ],
  ),
];
