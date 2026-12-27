import 'package:flutter/material.dart';
import '../account.dart';
import '../models/product.dart';
import 'meals.dart';
import '../widgets/product_card.dart';
import '../widgets/label_panel.dart';
import '../widgets/quick_comparison.dart';
import '../widgets/catalog_picker.dart';

Future<void> favorite(BuildContext context, Account account, Product p) async {
  try {
    await account.toggle(p.id);
  } catch (e) {
    if (context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message(e))));
    }
  }
}

// Keep zeroes from the label. Absent fields do not get a placeholder or an
// invented quantity. Older personal entries can have a partial table.
Map<String, String> values(Product p) => {
  'Ürün': p.name,
  'Marka': p.brand,
  'Referans': p.serving,
  if (p.calories != null) 'Enerji': '${p.calories} kcal',
  if (p.protein != null) 'Protein': '${p.protein} g',
  if (p.carbs != null) 'Karbonhidrat': '${p.carbs} g',
  if (p.fat != null) 'Yağ': '${p.fat} g',
  if (p.sugar != null) 'Şeker': '${p.sugar} g',
  if (p.saturatedFat != null) 'Doymuş yağ': '${p.saturatedFat} g',
  if (p.salt != null) 'Tuz': '${p.salt} g',
  if (p.fiber != null) 'Lif': '${p.fiber} g',
  if (p.transFat != null) 'Trans yağ': '${p.transFat} g',
};

class Comparison extends StatelessWidget {
  const Comparison(this.account, this.productIds, {super.key})
    : assert(productIds.length >= 2 && productIds.length <= 4);
  final Account account;
  final List<String> productIds;

  List<Product> get items => [
    for (final id in productIds)
      account.products.firstWhere((product) => product.id == id),
  ];
  @override
  Widget build(BuildContext context) {
    final products = items;
    final columns = products.map(values).toList();
    final shared = columns.first.keys
        .where((label) => columns.every((column) => column.containsKey(label)))
        .toSet();
    return Scaffold(
      appBar: AppBar(title: const Text('Karşılaştır')),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            QuickComparison(
              products,
              account,
              (p) => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProductDetailScreen(account, p.id),
                ),
              ),
            ),
            ExpansionTile(
              title: const Text('Katkılar ve içindekiler'),
              childrenPadding: const EdgeInsets.symmetric(horizontal: 8),
              children: [LabelPanel(products)],
            ),
            ExpansionTile(
              title: const Text('Besin değerleri'),
              children: [
                for (final label in shared.difference({
                  'Ürün',
                  'Marka',
                  'Referans',
                })) ...[
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    color: const Color(0xfff0f6f1),
                    child: Text(
                      label,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  for (final (index, p) in products.indexed)
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text('${p.brand} · ${p.name}\n${p.serving}'),
                          ),
                          const SizedBox(width: 8),
                          Flexible(
                            child: Align(
                              alignment: Alignment.centerRight,
                              child: Text(
                                columns[index][label]!,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
                for (final (index, column) in columns.indexed)
                  for (final entry in column.entries)
                    if (!shared.contains(entry.key))
                      ListTile(
                        title: Text(
                          '${products[index].brand} · ${products[index].name}',
                        ),
                        subtitle: Text(
                          '${entry.key} · ${entry.value} / ${products[index].serving}',
                        ),
                      ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen(this.account, this.id, {super.key});
  final Account account;
  final String id;
  @override
  Widget build(BuildContext context) {
    final p = account.products.firstWhere((p) => p.id == id);
    final alternatives = p.alternatives(account.products);
    return Scaffold(
      appBar: AppBar(title: const Text('Ürün detayı')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          if (p.image.isNotEmpty)
            SizedBox(
              height: 180,
              child: ProductImage(p, account, detail: true),
            ),
          Text(p.name, style: Theme.of(context).textTheme.headlineSmall),
          Text('${p.brand} · ${p.category}'),
          Text(p.description),
          if (alternatives.isNotEmpty)
            OutlinedButton(
              onPressed: () async {
                final selected = await showCatalogPicker(
                  context,
                  title: p.family,
                  preview: (id) {
                    final other = alternatives.firstWhere(
                      (item) => item.id == id,
                    );
                    return other.image.isEmpty
                        ? null
                        : SizedBox.square(
                            dimension: 42,
                            child: ProductImage(other, account),
                          );
                  },
                  note:
                      '${p.brand} ${p.name} (${p.serving}) ile karşılaştırmak için en fazla üç ürün seç. En az katkı eşleşenler önce gösterilir.',
                  options: [
                    for (final other in alternatives)
                      (
                        id: other.id,
                        title: '${other.brand} · ${other.name}',
                        description: [
                          other.serving,
                          other.review?.summary ??
                              'Etiket analizi mevcut değil',
                          ...?other.review?.signals,
                        ].join(' · '),
                      ),
                  ],
                  limit: 3,
                  action: 'Etiketleri karşılaştır',
                );
                if (context.mounted && selected != null) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => Comparison(account, [p.id, ...selected]),
                    ),
                  );
                }
              },
              child: Text(
                'Benzerleri karşılaştır (${alternatives.length})',
                textAlign: TextAlign.center,
              ),
            ),
          LabelPanel([p]),
          for (final entry in values(p).entries.skip(2))
            ListTile(title: Text(entry.key), subtitle: Text(entry.value)),
          if (p.nutritionSource.isNotEmpty)
            ListTile(
              title: const Text('Besin değerlerinin kaynağı'),
              subtitle: Text(
                [
                  p.nutritionSource,
                  if (p.nutritionNote.isNotEmpty) p.nutritionNote,
                ].join('\n'),
              ),
            ),
          ListenableBuilder(
            listenable: account,
            builder: (_, _) => OutlinedButton(
              onPressed: () => favorite(context, account, p),
              child: Text(
                account.favorites.contains(id)
                    ? 'Favorilerden çıkar'
                    : 'Favorilere ekle',
              ),
            ),
          ),
          FilledButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => Meals(account, product: p)),
            ),
            child: const Text('Öğüne ekle'),
          ),
        ],
      ),
    );
  }
}
