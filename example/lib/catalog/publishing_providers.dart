import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Local artwork keyed by the same identifiers used by the setup CLI.
const providerAssets = <String, String>{
  'medium': 'assets/medium.jpg',
  'tumblr': 'assets/tumblr.jpg',
};

/// Publishing workflows with editable inputs.
final providerSpecs = <AppSpec>[
  AppSpec(
    id: 'medium',
    name: 'Medium',
    assetName: providerAssets['medium']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Medium.open()',
        buttonLabel: 'Open Medium',
        runner: OpenAppRunner(Medium.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open profile',
        apiLabel: 'Medium.openProfile(username)',
        buttonLabel: 'Open profile',
        fields: const [ActionField(key: 'username', label: 'Username', defaultValue: 'example')],
        runner: AppActionRunner((v) => Medium.openProfile(username: v.value('username'))),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open story',
        apiLabel: 'Medium.openStory(publication, story)',
        buttonLabel: 'Open story',
        fields: const [
          ActionField(key: 'publication', label: 'Publication', defaultValue: 'example'),
          ActionField(key: 'story', label: 'Story', defaultValue: 'example-123'),
        ],
        runner: AppActionRunner((v) => Medium.openStory(publication: v.value('publication'), story: v.value('story'))),
      ),
    ],
  ),
  AppSpec(
    id: 'tumblr',
    name: 'Tumblr',
    assetName: providerAssets['tumblr']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Tumblr.open()',
        buttonLabel: 'Open Tumblr',
        runner: OpenAppRunner(Tumblr.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open post',
        apiLabel: 'Tumblr.openPost(blog, postId)',
        buttonLabel: 'Open post',
        fields: const [
          ActionField(key: 'blog', label: 'Blog', defaultValue: 'example'),
          ActionField(key: 'postId', label: 'Post ID', defaultValue: '123'),
        ],
        runner: AppActionRunner((v) => Tumblr.openPost(blog: v.value('blog'), postId: v.value('postId'))),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Share link',
        apiLabel: 'Tumblr.shareLink(url, title, caption)',
        buttonLabel: 'Share link',
        fields: const [
          ActionField(key: 'url', label: 'Url', defaultValue: 'https://example.org/'),
          ActionField(key: 'title', label: 'Title', optional: true),
          ActionField(key: 'caption', label: 'Caption', optional: true),
        ],
        runner: AppActionRunner(
          (v) => Tumblr.shareLink(
            url: Uri.parse(v.value('url')),
            title: v.optionalValue('title'),
            caption: v.optionalValue('caption'),
          ),
        ),
      ),
    ],
  ),
];
