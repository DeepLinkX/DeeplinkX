import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Local artwork keyed by the same identifiers used by the setup CLI.
const providerAssets = <String, String>{
  'epic_games_store': 'assets/epic_games_store.png',
  'steam': 'assets/steam.png',
};

/// Stores workflows with editable inputs.
final providerSpecs = <AppSpec>[
  AppSpec(
    id: 'epic_games_store',
    name: 'Epic Games Store',
    assetName: providerAssets['epic_games_store']!,
    category: CatalogCategory.stores,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open store',
        apiLabel: 'EpicGamesStore.open()',
        buttonLabel: 'Open Epic Games Store',
        runner: OpenAppRunner(EpicGamesStore.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app page',
        apiLabel: 'EpicGamesStore.openAppPage(locale, productSlug)',
        buttonLabel: 'Open app page',
        fields: const [
          ActionField(key: 'locale', label: 'Locale', defaultValue: 'en-US'),
          ActionField(key: 'productSlug', label: 'Product slug', defaultValue: 'example'),
        ],
        runner: AppActionRunner(
          (v) => EpicGamesStore.openAppPage(locale: v.value('locale'), productSlug: v.value('productSlug')),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'steam',
    name: 'Steam',
    assetName: providerAssets['steam']!,
    category: CatalogCategory.stores,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open store',
        apiLabel: 'Steam.open()',
        buttonLabel: 'Open Steam',
        runner: OpenAppRunner(Steam.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app page',
        apiLabel: 'Steam.openAppPage(appId)',
        buttonLabel: 'Open app page',
        fields: const [ActionField(key: 'appId', label: 'App ID', defaultValue: '123')],
        runner: AppActionRunner((v) => Steam.openAppPage(appId: v.value('appId'))),
      ),
    ],
  ),
];
