import 'package:flutter/material.dart';
import '../models/product.dart';
import 'product_card.dart';

String labelVerdict(List<Product> products) {
  if (products.any((p) => !p.canRank)) {
    return 'Eksik veya doğrulanmamış etiketler için sıralama yapılmadı.';
  }
  if (products.any((p) => !p.sameType(products.first))) {
    return 'Sıralama için aynı türde ürünler seç.';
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
            if (products.any((p) => p.serving != products.first.serving))
              const Text(
                'Referans ölçüleri farklı. Katkı sayıları etikete aittir. Besin değerlerini doğrudan karşılaştırma.',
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
            if (compare &&
                !product.userProvided &&
                product.image.startsWith('/images/products/'))
              Center(
                child: SizedBox(height: 88, child: ProductImage(product, null)),
              ),
            if (compare)
              Text(
                '${product.brand} · ${product.name}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            if (product.family.isNotEmpty)
              Text(
                '${product.family} · ${product.serving}',
                style: Theme.of(context).textTheme.bodySmall,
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
              if (review.signals.isNotEmpty) ...[
                const SizedBox(height: 10),
                const Text(
                  'Etikette öne çıkanlar',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final signal in review.signals)
                      DecoratedBox(
                        decoration: BoxDecoration(
                          color: const Color(0xfffff4d6),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          child: Text(
                            signal,
                            style: const TextStyle(
                              fontSize: 13,
                              color: Color(0xff78350f),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  'Bu işaretler katkı sayısından ayrı gösterilir.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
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
