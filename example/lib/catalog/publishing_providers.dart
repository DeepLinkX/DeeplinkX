import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Local artwork keyed by the same identifiers used by the setup CLI.
const providerAssets = <String, String>{
  'vk': 'assets/vk.png',
  'weibo': 'assets/weibo.jpg',
};

/// Publishing workflows with editable inputs.
final providerSpecs = <AppSpec>[
  AppSpec(
    id: 'vk',
    name: 'VK',
    assetName: providerAssets['vk']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'VK.open()',
        buttonLabel: 'Open VK',
        runner: OpenAppRunner(VK.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open post',
        apiLabel: 'VK.openPost(ownerId, postId)',
        buttonLabel: 'Open post',
        fields: const [
          ActionField(key: 'ownerId', label: 'Owner ID', defaultValue: '123'),
          ActionField(key: 'postId', label: 'Post ID', defaultValue: '123'),
        ],
        runner: AppActionRunner((v) => VK.openPost(ownerId: v.value('ownerId'), postId: v.value('postId'))),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open profile',
        apiLabel: 'VK.openProfile(userId)',
        buttonLabel: 'Open profile',
        fields: const [ActionField(key: 'userId', label: 'User ID', defaultValue: '123')],
        runner: AppActionRunner((v) => VK.openProfile(userId: v.value('userId'))),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open community',
        apiLabel: 'VK.openCommunity(communityId)',
        buttonLabel: 'Open community',
        fields: const [ActionField(key: 'communityId', label: 'Community ID', defaultValue: '123')],
        runner: AppActionRunner((v) => VK.openCommunity(communityId: v.value('communityId'))),
      ),
    ],
  ),
  AppSpec(
    id: 'weibo',
    name: 'Weibo',
    assetName: providerAssets['weibo']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Weibo.open()',
        buttonLabel: 'Open Weibo',
        runner: OpenAppRunner(Weibo.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open post',
        apiLabel: 'Weibo.openPost(ownerId, postId)',
        buttonLabel: 'Open post',
        fields: const [
          ActionField(key: 'ownerId', label: 'Owner ID', defaultValue: '123'),
          ActionField(key: 'postId', label: 'Post ID', defaultValue: '123'),
        ],
        runner: AppActionRunner((v) => Weibo.openPost(ownerId: v.value('ownerId'), postId: v.value('postId'))),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open profile',
        apiLabel: 'Weibo.openProfile(userId)',
        buttonLabel: 'Open profile',
        fields: const [ActionField(key: 'userId', label: 'User ID', defaultValue: '123')],
        runner: AppActionRunner((v) => Weibo.openProfile(userId: v.value('userId'))),
      ),
    ],
  ),
];
