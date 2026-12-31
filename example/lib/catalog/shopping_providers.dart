import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Local artwork keyed by the same identifiers used by the setup CLI.
const providerAssets = <String, String>{
  'amazon_shopping': 'assets/amazon_shopping.jpg',
  'digikala': 'assets/digikala.png',
  'ebay': 'assets/ebay.jpg',
  'etsy': 'assets/etsy.jpg',
  'shop': 'assets/shop.jpg',
  'torob': 'assets/torob.png',
};

/// Shopping workflows with editable inputs.
final providerSpecs = <AppSpec>[
  AppSpec(
    id: 'amazon_shopping',
    name: 'Amazon Shopping',
    assetName: providerAssets['amazon_shopping']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'AmazonShopping.open()',
        buttonLabel: 'Open Amazon Shopping',
        runner: OpenAppRunner(AmazonShopping.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open product',
        apiLabel: 'AmazonShopping.openProduct(productId, marketplace)',
        buttonLabel: 'Open product',
        fields: const [
          ActionField(key: 'productId', label: 'Product ID', defaultValue: 'B000000001'),
          ActionField(key: 'marketplace', label: 'Marketplace', defaultValue: 'us'),
        ],
        runner: AppActionRunner(
          (v) => AmazonShopping.openProduct(
            productId: v.value('productId'),
            marketplace: AmazonMarketplace.values.byName(v.value('marketplace')),
          ),
        ),
      ),
    ],
  ),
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
    id: 'ebay',
    name: 'eBay',
    assetName: providerAssets['ebay']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'EBay.open()',
        buttonLabel: 'Open eBay',
        runner: OpenAppRunner(EBay.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open item',
        apiLabel: 'EBay.openItem(itemId, marketplace)',
        buttonLabel: 'Open item',
        fields: const [
          ActionField(key: 'itemId', label: 'Item ID', defaultValue: '123'),
          ActionField(key: 'marketplace', label: 'Marketplace', defaultValue: 'us'),
        ],
        runner: AppActionRunner(
          (v) => EBay.openItem(
            itemId: v.value('itemId'),
            marketplace: EBayMarketplace.values.byName(v.value('marketplace')),
          ),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'etsy',
    name: 'Etsy',
    assetName: providerAssets['etsy']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Etsy.open()',
        buttonLabel: 'Open Etsy',
        runner: OpenAppRunner(Etsy.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open shop',
        apiLabel: 'Etsy.openShop(shop)',
        buttonLabel: 'Open shop',
        fields: const [ActionField(key: 'shop', label: 'Shop', defaultValue: 'example')],
        runner: AppActionRunner((v) => Etsy.openShop(shop: v.value('shop'))),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open listing',
        apiLabel: 'Etsy.openListing(listingId)',
        buttonLabel: 'Open listing',
        fields: const [ActionField(key: 'listingId', label: 'Listing ID', defaultValue: '123')],
        runner: AppActionRunner((v) => Etsy.openListing(listingId: v.value('listingId'))),
      ),
    ],
  ),
  AppSpec(
    id: 'shop',
    name: 'Shop',
    assetName: providerAssets['shop']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Shop.open()',
        buttonLabel: 'Open Shop',
        runner: OpenAppRunner(Shop.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open product',
        apiLabel: 'Shop.openProduct(productId)',
        buttonLabel: 'Open product',
        fields: const [ActionField(key: 'productId', label: 'Product ID', defaultValue: '123')],
        runner: AppActionRunner((v) => Shop.openProduct(productId: v.value('productId'))),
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
