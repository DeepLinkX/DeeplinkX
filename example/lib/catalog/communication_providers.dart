import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Local artwork keyed by the same identifiers used by the setup CLI.
const providerAssets = <String, String>{
  'microsoft_teams': 'assets/microsoft_teams.jpg',
  'notion': 'assets/notion.jpg',
};

/// Communication workflows with editable inputs.
final providerSpecs = <AppSpec>[
  AppSpec(
    id: 'microsoft_teams',
    name: 'Microsoft Teams',
    assetName: providerAssets['microsoft_teams']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'MicrosoftTeams.open()',
        buttonLabel: 'Open Microsoft Teams',
        runner: OpenAppRunner(MicrosoftTeams.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open message',
        apiLabel: 'MicrosoftTeams.openMessage(threadId, messageId)',
        buttonLabel: 'Open message',
        fields: const [
          ActionField(key: 'threadId', label: 'Thread ID', defaultValue: '123'),
          ActionField(key: 'messageId', label: 'Message ID', defaultValue: '123'),
        ],
        runner: AppActionRunner(
          (v) => MicrosoftTeams.openMessage(threadId: v.value('threadId'), messageId: v.value('messageId')),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'notion',
    name: 'Notion',
    assetName: providerAssets['notion']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Notion.open()',
        buttonLabel: 'Open Notion',
        runner: OpenAppRunner(Notion.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open block',
        apiLabel: 'Notion.openBlock(title, pageId, blockId)',
        buttonLabel: 'Open block',
        fields: const [
          ActionField(key: 'title', label: 'Title', defaultValue: 'example'),
          ActionField(key: 'pageId', label: 'Page ID', defaultValue: '0123456789abcdef0123456789abcdef'),
          ActionField(key: 'blockId', label: 'Block ID', defaultValue: 'abcdef0123456789abcdef0123456789'),
        ],
        runner: AppActionRunner(
          (v) => Notion.openBlock(title: v.value('title'), pageId: v.value('pageId'), blockId: v.value('blockId')),
        ),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open page',
        apiLabel: 'Notion.openPage(pageId)',
        buttonLabel: 'Open page',
        fields: const [ActionField(key: 'pageId', label: 'Page ID', defaultValue: '0123456789abcdef0123456789abcdef')],
        runner: AppActionRunner((v) => Notion.openPage(pageId: v.value('pageId'))),
      ),
    ],
  ),
];
