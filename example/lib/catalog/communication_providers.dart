import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Local artwork keyed by the same identifiers used by the setup CLI.
const providerAssets = <String, String>{
  'rubika': 'assets/rubika.png',
};

/// Communication workflows with editable inputs.
final providerSpecs = <AppSpec>[
  AppSpec(
    id: 'rubika',
    name: 'Rubika',
    assetName: providerAssets['rubika']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Rubika.open()',
        buttonLabel: 'Open Rubika',
        runner: OpenAppRunner(Rubika.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open post',
        apiLabel: 'Rubika.openPost(username, postId)',
        buttonLabel: 'Open post',
        fields: const [
          ActionField(key: 'username', label: 'Username', defaultValue: 'example'),
          ActionField(key: 'postId', label: 'Post ID', defaultValue: '123'),
        ],
        runner: AppActionRunner((v) => Rubika.openPost(username: v.value('username'), postId: v.value('postId'))),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open profile',
        apiLabel: 'Rubika.openProfile(username)',
        buttonLabel: 'Open profile',
        fields: const [ActionField(key: 'username', label: 'Username', defaultValue: 'example')],
        runner: AppActionRunner((v) => Rubika.openProfile(username: v.value('username'))),
      ),
    ],
  ),
];
