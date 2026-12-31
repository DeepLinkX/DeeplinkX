import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Local artwork keyed by the same identifiers used by the setup CLI.
const providerAssets = <String, String>{
  'bale': 'assets/bale.png',
  'eitaa': 'assets/eitaa.png',
  'igap': 'assets/igap.png',
  'rubika': 'assets/rubika.png',
  'soroush_plus': 'assets/soroush_plus.png',
};

/// Communication workflows with editable inputs.
final providerSpecs = <AppSpec>[
  AppSpec(
    id: 'bale',
    name: 'Bale',
    assetName: providerAssets['bale']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Bale.open()',
        buttonLabel: 'Open Bale',
        runner: OpenAppRunner(Bale.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open profile',
        apiLabel: 'Bale.openProfile(username)',
        buttonLabel: 'Open profile',
        fields: const [ActionField(key: 'username', label: 'Username', defaultValue: 'example')],
        runner: AppActionRunner((v) => Bale.openProfile(username: v.value('username'))),
      ),
    ],
  ),
  AppSpec(
    id: 'eitaa',
    name: 'Eitaa',
    assetName: providerAssets['eitaa']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Eitaa.open()',
        buttonLabel: 'Open Eitaa',
        runner: OpenAppRunner(Eitaa.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open post',
        apiLabel: 'Eitaa.openPost(username, postId)',
        buttonLabel: 'Open post',
        fields: const [
          ActionField(key: 'username', label: 'Username', defaultValue: 'example'),
          ActionField(key: 'postId', label: 'Post ID', defaultValue: '123'),
        ],
        runner: AppActionRunner((v) => Eitaa.openPost(username: v.value('username'), postId: v.value('postId'))),
      ),
    ],
  ),
  AppSpec(
    id: 'igap',
    name: 'iGap',
    assetName: providerAssets['igap']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'IGap.open()',
        buttonLabel: 'Open iGap',
        runner: OpenAppRunner(IGap.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open profile',
        apiLabel: 'IGap.openProfile(username)',
        buttonLabel: 'Open profile',
        fields: const [ActionField(key: 'username', label: 'Username', defaultValue: 'example')],
        runner: AppActionRunner((v) => IGap.openProfile(username: v.value('username'))),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open channel',
        apiLabel: 'IGap.openChannel(username)',
        buttonLabel: 'Open channel',
        fields: const [ActionField(key: 'username', label: 'Username', defaultValue: 'example')],
        runner: AppActionRunner((v) => IGap.openChannel(username: v.value('username'))),
      ),
    ],
  ),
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
  AppSpec(
    id: 'soroush_plus',
    name: 'Soroush Plus',
    assetName: providerAssets['soroush_plus']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'SoroushPlus.open()',
        buttonLabel: 'Open Soroush Plus',
        runner: OpenAppRunner(SoroushPlus.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open profile',
        apiLabel: 'SoroushPlus.openProfile(username)',
        buttonLabel: 'Open profile',
        fields: const [ActionField(key: 'username', label: 'Username', defaultValue: 'example')],
        runner: AppActionRunner((v) => SoroushPlus.openProfile(username: v.value('username'))),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open channel',
        apiLabel: 'SoroushPlus.openChannel(username)',
        buttonLabel: 'Open channel',
        fields: const [ActionField(key: 'username', label: 'Username', defaultValue: 'example')],
        runner: AppActionRunner((v) => SoroushPlus.openChannel(username: v.value('username'))),
      ),
    ],
  ),
];
