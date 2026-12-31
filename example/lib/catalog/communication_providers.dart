import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Local artwork keyed by the same identifiers used by the setup CLI.
const providerAssets = <String, String>{
  'signal': 'assets/signal.jpg',
};

/// Communication workflows with editable inputs.
final providerSpecs = <AppSpec>[
  AppSpec(
    id: 'signal',
    name: 'Signal',
    assetName: providerAssets['signal']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Signal.open()',
        buttonLabel: 'Open Signal',
        runner: OpenAppRunner(Signal.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open group invite',
        apiLabel: 'Signal.openGroupInvite(link)',
        buttonLabel: 'Open group invite',
        fields: const [ActionField(key: 'link', label: 'Link', defaultValue: 'https://signal.group/#example')],
        runner: AppActionRunner((v) => Signal.openGroupInvite(link: Uri.parse(v.value('link')))),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open contact',
        apiLabel: 'Signal.openContact(link)',
        buttonLabel: 'Open contact',
        fields: const [ActionField(key: 'link', label: 'Link', defaultValue: 'https://signal.me/#eu/example')],
        runner: AppActionRunner((v) => Signal.openContact(link: Uri.parse(v.value('link')))),
      ),
    ],
  ),
];
