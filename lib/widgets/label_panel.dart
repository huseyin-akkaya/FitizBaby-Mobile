import 'package:flutter/material.dart';
import '../models/product.dart';

String labelVerdict(List<Product> products) {
  if (products.any((p) => p.review?.rankable != true)) {
    return 'Eksik veya doğrulanmamış etiketler için sıralama yapılmadı.';
  }
  if (products.any((p) => p.category != products.first.category)) {
    return 'Farklı kategorileri ayrı ayrı inceleyebilirsin.';
  }
  final min = products
      .map((p) => p.review!.items.length)
      .reduce((a, b) => a < b ? a : b);
  final best = products.where((p) => p.review!.items.length == min);
  if (best.length == products.length) return 'Eşleşen katkı sayısı aynı.';
  return 'En az katkı eşleşmesi · ${best.map((p) => "${p.brand} ${p.name}").join(" ve ")}';
}

class LabelPanel extends StatelessWidget {
  const LabelPanel(this.products, {super.key});
  final List<Product> products;

  @override
  Widget build(BuildContext context) {
    final compare = products.length > 1;
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 12),
      color: const Color(0xffeffaf2),
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              compare
                  ? 'Hangi üründe daha az katkı var?'
                  : 'Katkılar ve koruyucular',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            if (compare)
              Text(
                labelVerdict(products),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xff166534),
                ),
              ),
            for (final product in products) _ReviewCard(product, compare),
            const Text(
              'Tanınan katkılar ad veya E koduna göre bir kez sayılır. Eşleşme olmaması katkısızlığı kanıtlamaz. Sayı, miktarı veya ürünün ne kadar sağlıklı olduğunu göstermez.',
            ),
          ],
        ),
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  const _ReviewCard(this.product, this.compare);
  final Product product;
  final bool compare;
  @override
  Widget build(BuildContext context) {
    final review = product.review;
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      color: Colors.white,
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (compare)
              Text(
                '${product.brand} · ${product.name}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            if (product.userProvided)
              const Text('Kullanıcı beyanı · Doğrulanmadı'),
            if (review == null)
              const Text('Etiket analizi mevcut değil')
            else ...[
              Text(
                review.items.isNotEmpty
                    ? '${review.items.length} farklı katkı eşleşti'
                    : review.summary,
              ),
              if (review.declared)
                Container(
                  margin: const EdgeInsets.only(top: 6),
                  padding: const EdgeInsets.all(8),
                  color: const Color(0xfffff4d6),
                  child: Text(
                    ['Koruyucu beyanı var', ...review.preservatives].join('\n'),
                    style: const TextStyle(
                      color: Color(0xff78350f),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                )
              else
                const Text('Koruyucu eşleşmesi yok.'),
              if (review.unknown.isNotEmpty)
                Text('Kontrol et · ${review.unknown.join(", ")}'),
            ],
            if (product.ingredients.isNotEmpty)
              ExpansionTile(
                tilePadding: EdgeInsets.zero,
                expandedCrossAxisAlignment: CrossAxisAlignment.start,
                expandedAlignment: Alignment.centerLeft,
                title: const Text('İçindekiler'),
                children: [
                  if (review != null && review.items.isNotEmpty) ...[
                    Text(review.items.join('\n')),
                    const Divider(),
                  ],
                  Text(product.ingredients.join(' · ')),
                  if (product.source.isNotEmpty)
                    Text(
                      product.source,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
