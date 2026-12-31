import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Local artwork keyed by the same identifiers used by the setup CLI.
const providerAssets = <String, String>{
  'apple_podcasts': 'assets/apple_podcasts.jpg',
  'pocket_casts': 'assets/pocket_casts.jpg',
};

/// Media workflows with editable inputs.
final providerSpecs = <AppSpec>[
  AppSpec(
    id: 'apple_podcasts',
    name: 'Apple Podcasts',
    assetName: providerAssets['apple_podcasts']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'ApplePodcasts.open()',
        buttonLabel: 'Open Apple Podcasts',
        runner: OpenAppRunner(ApplePodcasts.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open episode',
        apiLabel: 'ApplePodcasts.openEpisode(storefront, slug, showId, episodeId)',
        buttonLabel: 'Open episode',
        fields: const [
          ActionField(key: 'storefront', label: 'Storefront', defaultValue: 'us'),
          ActionField(key: 'slug', label: 'Slug', defaultValue: 'example'),
          ActionField(key: 'showId', label: 'Show ID', defaultValue: '123'),
          ActionField(key: 'episodeId', label: 'Episode ID', defaultValue: '123'),
        ],
        runner: AppActionRunner(
          (v) => ApplePodcasts.openEpisode(
            storefront: v.value('storefront'),
            slug: v.value('slug'),
            showId: v.value('showId'),
            episodeId: v.value('episodeId'),
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open show',
        apiLabel: 'ApplePodcasts.openShow(storefront, slug, showId)',
        buttonLabel: 'Open show',
        fields: const [
          ActionField(key: 'storefront', label: 'Storefront', defaultValue: 'us'),
          ActionField(key: 'slug', label: 'Slug', defaultValue: 'example'),
          ActionField(key: 'showId', label: 'Show ID', defaultValue: '123'),
        ],
        runner: AppActionRunner(
          (v) => ApplePodcasts.openShow(
            storefront: v.value('storefront'),
            slug: v.value('slug'),
            showId: v.value('showId'),
          ),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'pocket_casts',
    name: 'Pocket Casts',
    assetName: providerAssets['pocket_casts']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'PocketCasts.open()',
        buttonLabel: 'Open Pocket Casts',
        runner: OpenAppRunner(PocketCasts.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open episode',
        apiLabel: 'PocketCasts.openEpisode(episodeId, offset)',
        buttonLabel: 'Open episode',
        fields: const [
          ActionField(key: 'episodeId', label: 'Episode ID', defaultValue: '123'),
          ActionField(key: 'offset', label: 'Start time in seconds', defaultValue: '30', optional: true),
        ],
        runner: AppActionRunner(
          (v) => PocketCasts.openEpisode(
            episodeId: v.value('episodeId'),
            offset: v.value('offset').isEmpty ? null : Duration(seconds: int.parse(v.value('offset'))),
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open show',
        apiLabel: 'PocketCasts.openShow(shareId)',
        buttonLabel: 'Open show',
        fields: const [ActionField(key: 'shareId', label: 'Share ID', defaultValue: '123')],
        runner: AppActionRunner((v) => PocketCasts.openShow(shareId: v.value('shareId'))),
      ),
    ],
  ),
];
