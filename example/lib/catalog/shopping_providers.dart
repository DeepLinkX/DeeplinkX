import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Local artwork keyed by the same identifiers used by the setup CLI.
const providerAssets = <String, String>{
  'digikala': 'assets/digikala.png',
  'torob': 'assets/torob.png',
};

/// Shopping workflows with editable inputs.
final providerSpecs = <AppSpec>[
  AppSpec(
    id: 'digikala',
    name: 'Digikala',
    assetName: providerAssets['digikala']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Digikala.open()',
        buttonLabel: 'Open Digikala',
        runner: OpenAppRunner(Digikala.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open product',
        apiLabel: 'Digikala.openProduct(productId)',
        buttonLabel: 'Open product',
        fields: const [ActionField(key: 'productId', label: 'Product ID', defaultValue: '123')],
        runner: AppActionRunner((v) => Digikala.openProduct(productId: v.value('productId'))),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open product variant',
        apiLabel: 'Digikala.openProductVariant(link)',
        buttonLabel: 'Open product variant',
        fields: const [
          ActionField(key: 'link', label: 'Link', defaultValue: 'https://www.digikala.com/product/dkp-3/دوربین'),
        ],
        runner: AppActionRunner((v) => Digikala.openProductVariant(link: Uri.parse(v.value('link')))),
      ),
    ],
  ),
  AppSpec(
    id: 'torob',
    name: 'Torob',
    assetName: providerAssets['torob']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Torob.open()',
        buttonLabel: 'Open Torob',
        runner: OpenAppRunner(Torob.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open product',
        apiLabel: 'Torob.openProduct(productId)',
        buttonLabel: 'Open product',
        fields: const [ActionField(key: 'productId', label: 'Product ID', defaultValue: '123')],
        runner: AppActionRunner((v) => Torob.openProduct(productId: v.value('productId'))),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open comparison',
        apiLabel: 'Torob.openComparison(link)',
        buttonLabel: 'Open comparison',
        fields: const [ActionField(key: 'link', label: 'Link', defaultValue: 'https://torob.com/p/example/مدل')],
        runner: AppActionRunner((v) => Torob.openComparison(link: Uri.parse(v.value('link')))),
      ),
    ],
  ),
];
