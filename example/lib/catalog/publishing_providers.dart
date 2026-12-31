import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Local artwork keyed by the same identifiers used by the setup CLI.
const providerAssets = <String, String>{
  'behance': 'assets/behance.jpg',
  'patreon': 'assets/patreon.jpg',
};

/// Publishing workflows with editable inputs.
final providerSpecs = <AppSpec>[
  AppSpec(
    id: 'behance',
    name: 'Behance',
    assetName: providerAssets['behance']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Behance.open()',
        buttonLabel: 'Open Behance',
        runner: OpenAppRunner(Behance.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open project',
        apiLabel: 'Behance.openProject(projectId, title)',
        buttonLabel: 'Open project',
        fields: const [
          ActionField(key: 'projectId', label: 'Project ID', defaultValue: '123'),
          ActionField(key: 'title', label: 'Title', defaultValue: 'example'),
        ],
        runner: AppActionRunner((v) => Behance.openProject(projectId: v.value('projectId'), title: v.value('title'))),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open creator',
        apiLabel: 'Behance.openCreator(creator)',
        buttonLabel: 'Open creator',
        fields: const [ActionField(key: 'creator', label: 'Creator', defaultValue: 'example')],
        runner: AppActionRunner((v) => Behance.openCreator(creator: v.value('creator'))),
      ),
    ],
  ),
  AppSpec(
    id: 'patreon',
    name: 'Patreon',
    assetName: providerAssets['patreon']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Patreon.open()',
        buttonLabel: 'Open Patreon',
        runner: OpenAppRunner(Patreon.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open post',
        apiLabel: 'Patreon.openPost(slug, postId)',
        buttonLabel: 'Open post',
        fields: const [
          ActionField(key: 'slug', label: 'Slug', defaultValue: 'example'),
          ActionField(key: 'postId', label: 'Post ID', defaultValue: '123'),
        ],
        runner: AppActionRunner((v) => Patreon.openPost(slug: v.value('slug'), postId: v.value('postId'))),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open creator',
        apiLabel: 'Patreon.openCreator(creator)',
        buttonLabel: 'Open creator',
        fields: const [ActionField(key: 'creator', label: 'Creator', defaultValue: 'example')],
        runner: AppActionRunner((v) => Patreon.openCreator(creator: v.value('creator'))),
      ),
    ],
  ),
];
