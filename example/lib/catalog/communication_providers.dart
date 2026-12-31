import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Local artwork keyed by the same identifiers used by the setup CLI.
const providerAssets = <String, String>{
  'line': 'assets/line.jpg',
  'viber': 'assets/viber.jpg',
};

/// Communication workflows with editable inputs.
final providerSpecs = <AppSpec>[
  AppSpec(
    id: 'line',
    name: 'LINE',
    assetName: providerAssets['line']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Line.open()',
        buttonLabel: 'Open LINE',
        runner: OpenAppRunner(Line.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open account',
        apiLabel: 'Line.openAccount(account)',
        buttonLabel: 'Open account',
        fields: const [ActionField(key: 'account', label: 'Account', defaultValue: 'example')],
        runner: AppActionRunner((v) => Line.openAccount(account: v.value('account'))),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Share text',
        apiLabel: 'Line.shareText(text)',
        buttonLabel: 'Share text',
        fields: const [ActionField(key: 'text', label: 'Text', defaultValue: 'Hello from DeeplinkX')],
        runner: AppActionRunner((v) => Line.shareText(text: v.value('text'))),
      ),
    ],
  ),
  AppSpec(
    id: 'viber',
    name: 'Viber',
    assetName: providerAssets['viber']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Viber.open()',
        buttonLabel: 'Open Viber',
        runner: OpenAppRunner(Viber.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open bot',
        apiLabel: 'Viber.openBot(id)',
        buttonLabel: 'Open bot',
        fields: const [ActionField(key: 'id', label: 'Id', defaultValue: 'example')],
        runner: AppActionRunner((v) => Viber.openBot(id: v.value('id'))),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Share text',
        apiLabel: 'Viber.shareText(text)',
        buttonLabel: 'Share text',
        fields: const [ActionField(key: 'text', label: 'Text', defaultValue: 'Hello from DeeplinkX')],
        runner: AppActionRunner((v) => Viber.shareText(text: v.value('text'))),
      ),
    ],
  ),
];
