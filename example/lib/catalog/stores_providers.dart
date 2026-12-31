import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Local artwork keyed by the same identifiers used by the setup CLI.
const providerAssets = <String, String>{
  'fdroid': 'assets/fdroid.png',
  'indus_appstore': 'assets/indus_appstore.png',
  'one_store': 'assets/one_store.png',
};

/// Stores workflows with editable inputs.
final providerSpecs = <AppSpec>[
  AppSpec(
    id: 'fdroid',
    name: 'F-Droid',
    assetName: providerAssets['fdroid']!,
    category: CatalogCategory.stores,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open store',
        apiLabel: 'FDroid.open()',
        buttonLabel: 'Open F-Droid',
        runner: OpenAppRunner(FDroid.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app page',
        apiLabel: 'FDroid.openAppPage(packageName)',
        buttonLabel: 'Open app page',
        fields: const [ActionField(key: 'packageName', label: 'Package name', defaultValue: 'org.telegram.messenger')],
        runner: AppActionRunner((v) => FDroid.openAppPage(packageName: v.value('packageName'))),
      ),
    ],
  ),
  AppSpec(
    id: 'indus_appstore',
    name: 'Indus Appstore',
    assetName: providerAssets['indus_appstore']!,
    category: CatalogCategory.stores,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open store',
        apiLabel: 'IndusAppstore.open()',
        buttonLabel: 'Open Indus Appstore',
        runner: OpenAppRunner(IndusAppstore.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app page',
        apiLabel: 'IndusAppstore.openAppPage(category, slug, packageName)',
        buttonLabel: 'Open app page',
        fields: const [
          ActionField(key: 'category', label: 'Category', defaultValue: 'communication'),
          ActionField(key: 'slug', label: 'Slug', defaultValue: 'example'),
          ActionField(key: 'packageName', label: 'Package name', defaultValue: 'org.telegram.messenger'),
        ],
        runner: AppActionRunner(
          (v) => IndusAppstore.openAppPage(
            category: v.value('category'),
            slug: v.value('slug'),
            packageName: v.value('packageName'),
          ),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'one_store',
    name: 'ONE store',
    assetName: providerAssets['one_store']!,
    category: CatalogCategory.stores,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open store',
        apiLabel: 'OneStore.open()',
        buttonLabel: 'Open ONE store',
        runner: OpenAppRunner(OneStore.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app page',
        apiLabel: 'OneStore.openAppPage(pid)',
        buttonLabel: 'Open app page',
        fields: const [ActionField(key: 'pid', label: 'Pid', defaultValue: '0000753446')],
        runner: AppActionRunner((v) => OneStore.openAppPage(pid: v.value('pid'))),
      ),
    ],
  ),
];
