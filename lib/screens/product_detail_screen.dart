import 'package:flutter/material.dart';
import '../account.dart';
import '../models/product.dart';
import 'meals.dart';
import '../widgets/product_card.dart';
import '../widgets/label_panel.dart';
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

List<String> values(Product p) => [
  p.name,
  p.brand,
  p.serving,
  '${p.calories ?? '—'} kcal',
  '${p.protein ?? '—'} g',
  '${p.carbs ?? '—'} g',
  '${p.fat ?? '—'} g',
  '${p.sugar ?? '—'} g',
];
const labels = [
  'Ürün',
  'Marka',
  'Referans',
  'Enerji',
  'Protein',
  'Karbonhidrat',
  'Yağ',
  'Şeker',
];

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
    final columns = items.map(values).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Karşılaştır')),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: LabelPanel(items),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Table(
                defaultColumnWidth: const FixedColumnWidth(145),
                border: TableBorder.all(color: Colors.black12),
                children: [
                  for (int i = 0; i < labels.length; i++)
                    TableRow(
                      children: [
                        for (final value in [
                          labels[i],
                          for (final column in columns) column[i],
                        ])
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: Text(value),
                          ),
                      ],
                    ),
                ],
              ),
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
            SizedBox(height: 180, child: ProductImage(p, account)),
          Text(p.name, style: Theme.of(context).textTheme.headlineSmall),
          Text('${p.brand} · ${p.category}'),
          Text(p.description),
          if (alternatives.isNotEmpty)
            OutlinedButton(
              onPressed: () async {
                final selected = await showCatalogPicker(
                  context,
                  title: p.family,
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
          for (int i = 2; i < labels.length; i++)
            ListTile(title: Text(labels[i]), subtitle: Text(values(p)[i])),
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
