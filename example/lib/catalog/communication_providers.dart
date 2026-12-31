import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Local artwork keyed by the same identifiers used by the setup CLI.
const providerAssets = <String, String>{
  'git_hub': 'assets/git_hub.jpg',
};

/// Communication workflows with editable inputs.
final providerSpecs = <AppSpec>[
  AppSpec(
    id: 'git_hub',
    name: 'GitHub',
    assetName: providerAssets['git_hub']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'GitHub.open()',
        buttonLabel: 'Open GitHub',
        runner: OpenAppRunner(GitHub.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open issue',
        apiLabel: 'GitHub.openIssue(owner, repository, issueNumber)',
        buttonLabel: 'Open issue',
        fields: const [
          ActionField(key: 'owner', label: 'Owner', defaultValue: 'DeepLinkX'),
          ActionField(key: 'repository', label: 'Repository', defaultValue: 'DeeplinkX'),
          ActionField(key: 'issueNumber', label: 'Issue number', defaultValue: '123'),
        ],
        runner: AppActionRunner(
          (v) => GitHub.openIssue(
            owner: v.value('owner'),
            repository: v.value('repository'),
            issueNumber: v.value('issueNumber'),
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open repository',
        apiLabel: 'GitHub.openRepository(owner, repository)',
        buttonLabel: 'Open repository',
        fields: const [
          ActionField(key: 'owner', label: 'Owner', defaultValue: 'DeepLinkX'),
          ActionField(key: 'repository', label: 'Repository', defaultValue: 'DeeplinkX'),
        ],
        runner: AppActionRunner(
          (v) => GitHub.openRepository(owner: v.value('owner'), repository: v.value('repository')),
        ),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open pull request',
        apiLabel: 'GitHub.openPullRequest(owner, repository, number)',
        buttonLabel: 'Open pull request',
        fields: const [
          ActionField(key: 'owner', label: 'Owner', defaultValue: 'DeepLinkX'),
          ActionField(key: 'repository', label: 'Repository', defaultValue: 'DeeplinkX'),
          ActionField(key: 'number', label: 'Number', defaultValue: '123'),
        ],
        runner: AppActionRunner(
          (v) => GitHub.openPullRequest(
            owner: v.value('owner'),
            repository: v.value('repository'),
            number: v.value('number'),
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open profile',
        apiLabel: 'GitHub.openProfile(username)',
        buttonLabel: 'Open profile',
        fields: const [ActionField(key: 'username', label: 'Username', defaultValue: 'DeepLinkX')],
        runner: AppActionRunner((v) => GitHub.openProfile(username: v.value('username'))),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open file',
        apiLabel: 'GitHub.openFile(owner, repository, ref, pathSegments)',
        buttonLabel: 'Open file',
        fields: const [
          ActionField(key: 'owner', label: 'Owner', defaultValue: 'DeepLinkX'),
          ActionField(key: 'repository', label: 'Repository', defaultValue: 'DeeplinkX'),
          ActionField(key: 'ref', label: 'Ref', defaultValue: 'master'),
          ActionField(key: 'pathSegments', label: 'File path', defaultValue: 'lib/deeplink_x.dart'),
        ],
        runner: AppActionRunner(
          (v) => GitHub.openFile(
            owner: v.value('owner'),
            repository: v.value('repository'),
            ref: v.value('ref'),
            pathSegments: v.value('pathSegments').split('/').map((part) => part.trim()).toList(),
          ),
        ),
      ),
    ],
  ),
];
