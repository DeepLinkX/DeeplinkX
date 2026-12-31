import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Local artwork keyed by the same identifiers used by the setup CLI.
const providerAssets = <String, String>{
  'mastodon': 'assets/mastodon.jpg',
  'pixelfed': 'assets/pixelfed.png',
};

/// Publishing workflows with editable inputs.
final providerSpecs = <AppSpec>[
  AppSpec(
    id: 'mastodon',
    name: 'Mastodon',
    assetName: providerAssets['mastodon']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Mastodon.open()',
        buttonLabel: 'Open Mastodon',
        runner: OpenAppRunner(Mastodon.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open post',
        apiLabel: 'Mastodon.openPost(instance, username, postId, homeInstance)',
        buttonLabel: 'Open post',
        fields: const [
          ActionField(key: 'instance', label: 'Instance', defaultValue: 'https://mastodon.social'),
          ActionField(key: 'username', label: 'Username', defaultValue: 'example'),
          ActionField(key: 'postId', label: 'Post ID', defaultValue: '123'),
          ActionField(key: 'homeInstance', label: 'Home instance', optional: true),
        ],
        runner: AppActionRunner(
          (v) => Mastodon.openPost(
            instance: Uri.parse(v.value('instance')),
            username: v.value('username'),
            postId: v.value('postId'),
            homeInstance: v.value('homeInstance').isEmpty ? null : Uri.parse(v.value('homeInstance')),
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open profile',
        apiLabel: 'Mastodon.openProfile(instance, username, homeInstance)',
        buttonLabel: 'Open profile',
        fields: const [
          ActionField(key: 'instance', label: 'Instance', defaultValue: 'https://mastodon.social'),
          ActionField(key: 'username', label: 'Username', defaultValue: 'example'),
          ActionField(key: 'homeInstance', label: 'Home instance', optional: true),
        ],
        runner: AppActionRunner(
          (v) => Mastodon.openProfile(
            instance: Uri.parse(v.value('instance')),
            username: v.value('username'),
            homeInstance: v.value('homeInstance').isEmpty ? null : Uri.parse(v.value('homeInstance')),
          ),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'pixelfed',
    name: 'Pixelfed',
    assetName: providerAssets['pixelfed']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Pixelfed.open()',
        buttonLabel: 'Open Pixelfed',
        runner: OpenAppRunner(Pixelfed.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open post',
        apiLabel: 'Pixelfed.openPost(instance, username, postId, homeInstance)',
        buttonLabel: 'Open post',
        fields: const [
          ActionField(key: 'instance', label: 'Instance', defaultValue: 'https://pixelfed.social'),
          ActionField(key: 'username', label: 'Username', defaultValue: 'example'),
          ActionField(key: 'postId', label: 'Post ID', defaultValue: '123'),
          ActionField(key: 'homeInstance', label: 'Home instance', optional: true),
        ],
        runner: AppActionRunner(
          (v) => Pixelfed.openPost(
            instance: Uri.parse(v.value('instance')),
            username: v.value('username'),
            postId: v.value('postId'),
            homeInstance: v.value('homeInstance').isEmpty ? null : Uri.parse(v.value('homeInstance')),
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open profile',
        apiLabel: 'Pixelfed.openProfile(instance, username, homeInstance)',
        buttonLabel: 'Open profile',
        fields: const [
          ActionField(key: 'instance', label: 'Instance', defaultValue: 'https://pixelfed.social'),
          ActionField(key: 'username', label: 'Username', defaultValue: 'example'),
          ActionField(key: 'homeInstance', label: 'Home instance', optional: true),
        ],
        runner: AppActionRunner(
          (v) => Pixelfed.openProfile(
            instance: Uri.parse(v.value('instance')),
            username: v.value('username'),
            homeInstance: v.value('homeInstance').isEmpty ? null : Uri.parse(v.value('homeInstance')),
          ),
        ),
      ),
    ],
  ),
];
