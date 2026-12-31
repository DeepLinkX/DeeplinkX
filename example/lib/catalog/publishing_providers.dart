import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Local artwork keyed by the same identifiers used by the setup CLI.
const providerAssets = <String, String>{
  'lemon8': 'assets/lemon8.jpg',
  'red_note': 'assets/red_note.jpg',
};

/// Publishing workflows with editable inputs.
final providerSpecs = <AppSpec>[
  AppSpec(
    id: 'lemon8',
    name: 'Lemon8',
    assetName: providerAssets['lemon8']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Lemon8.open()',
        buttonLabel: 'Open Lemon8',
        runner: OpenAppRunner(Lemon8.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open article',
        apiLabel: 'Lemon8.openArticle(username, articleId)',
        buttonLabel: 'Open article',
        fields: const [
          ActionField(key: 'username', label: 'Username', defaultValue: 'example'),
          ActionField(key: 'articleId', label: 'Article ID', defaultValue: '123'),
        ],
        runner: AppActionRunner(
          (v) => Lemon8.openArticle(username: v.value('username'), articleId: v.value('articleId')),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'red_note',
    name: 'REDnote',
    assetName: providerAssets['red_note']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'RedNote.open()',
        buttonLabel: 'Open REDnote',
        runner: OpenAppRunner(RedNote.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open note',
        apiLabel: 'RedNote.openNote(noteId)',
        buttonLabel: 'Open note',
        fields: const [ActionField(key: 'noteId', label: 'Note ID', defaultValue: '123')],
        runner: AppActionRunner((v) => RedNote.openNote(noteId: v.value('noteId'))),
      ),
    ],
  ),
];
