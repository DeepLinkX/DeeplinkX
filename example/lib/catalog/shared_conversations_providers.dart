import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Local artwork keyed by the same identifiers used by the setup CLI.
const providerAssets = <String, String>{
  'claude': 'assets/claude.jpg',
  'gemini': 'assets/gemini.jpg',
  'microsoft_copilot': 'assets/microsoft_copilot.jpg',
};

/// Shared conversations workflows with editable inputs.
final providerSpecs = <AppSpec>[
  AppSpec(
    id: 'claude',
    name: 'Claude',
    assetName: providerAssets['claude']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Claude.open()',
        buttonLabel: 'Open Claude',
        runner: OpenAppRunner(Claude.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open shared conversation',
        apiLabel: 'Claude.openSharedConversation(shareId)',
        buttonLabel: 'Open shared conversation',
        fields: const [ActionField(key: 'shareId', label: 'Share ID', defaultValue: '123')],
        runner: AppActionRunner((v) => Claude.openSharedConversation(shareId: v.value('shareId'))),
      ),
    ],
  ),
  AppSpec(
    id: 'gemini',
    name: 'Gemini',
    assetName: providerAssets['gemini']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Gemini.open()',
        buttonLabel: 'Open Gemini',
        runner: OpenAppRunner(Gemini.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open shared conversation',
        apiLabel: 'Gemini.openSharedConversation(shareId)',
        buttonLabel: 'Open shared conversation',
        fields: const [ActionField(key: 'shareId', label: 'Share ID', defaultValue: '123')],
        runner: AppActionRunner((v) => Gemini.openSharedConversation(shareId: v.value('shareId'))),
      ),
    ],
  ),
  AppSpec(
    id: 'microsoft_copilot',
    name: 'Microsoft Copilot',
    assetName: providerAssets['microsoft_copilot']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'MicrosoftCopilot.open()',
        buttonLabel: 'Open Microsoft Copilot',
        runner: OpenAppRunner(MicrosoftCopilot.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open shared conversation',
        apiLabel: 'MicrosoftCopilot.openSharedConversation(shareId)',
        buttonLabel: 'Open shared conversation',
        fields: const [ActionField(key: 'shareId', label: 'Share ID', defaultValue: '123')],
        runner: AppActionRunner((v) => MicrosoftCopilot.openSharedConversation(shareId: v.value('shareId'))),
      ),
    ],
  ),
];
