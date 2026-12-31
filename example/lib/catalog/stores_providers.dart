import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Local artwork keyed by the same identifiers used by the setup CLI.
const providerAssets = <String, String>{
  'aptoide': 'assets/aptoide.png',
  'tencent_my_app': 'assets/tencent_my_app.png',
};

/// Stores workflows with editable inputs.
final providerSpecs = <AppSpec>[
  AppSpec(
    id: 'aptoide',
    name: 'Aptoide',
    assetName: providerAssets['aptoide']!,
    category: CatalogCategory.stores,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open store',
        apiLabel: 'Aptoide.open()',
        buttonLabel: 'Open Aptoide',
        runner: OpenAppRunner(Aptoide.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app page',
        apiLabel: 'Aptoide.openAppPage(slug, language)',
        buttonLabel: 'Open app page',
        fields: const [
          ActionField(key: 'slug', label: 'Slug', defaultValue: 'example'),
          ActionField(key: 'language', label: 'Language', defaultValue: 'en'),
        ],
        runner: AppActionRunner((v) => Aptoide.openAppPage(slug: v.value('slug'), language: v.value('language'))),
      ),
    ],
  ),
  AppSpec(
    id: 'tencent_my_app',
    name: 'Tencent MyApp',
    assetName: providerAssets['tencent_my_app']!,
    category: CatalogCategory.stores,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open store',
        apiLabel: 'TencentMyApp.open()',
        buttonLabel: 'Open Tencent MyApp',
        runner: OpenAppRunner(TencentMyApp.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app page',
        apiLabel: 'TencentMyApp.openAppPage(packageName)',
        buttonLabel: 'Open app page',
        fields: const [ActionField(key: 'packageName', label: 'Package name', defaultValue: 'org.telegram.messenger')],
        runner: AppActionRunner((v) => TencentMyApp.openAppPage(packageName: v.value('packageName'))),
      ),
    ],
  ),
];
