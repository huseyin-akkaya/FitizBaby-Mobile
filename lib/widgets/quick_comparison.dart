import 'dart:math' show min;
import 'package:flutter/material.dart';
import '../account.dart';
import '../models/product.dart';
import 'product_card.dart';

typedef Verdict = ({List<Product> leaders, String reason});

Verdict compareLabels(List<Product> items) {
  Verdict skip(String reason) => (leaders: <Product>[], reason: reason);
  if (items.length < 2) return skip('Bir ürün daha seç.');
  if (items.any((p) => !p.canRank)) {
    return skip('Eksik veya doğrulanmamış etiket var.');
  }
  if (items.first.serving.isEmpty ||
      items.any((p) => p.serving != items.first.serving)) {
    return skip('Referans ölçüleri farklı.');
  }
  if (items.first.family.isEmpty ||
      items.any((p) => !p.sameType(items.first))) {
    return skip('Aynı gruptan ürünler seç.');
  }
  int additives(Product p) => p.review!.items.length;
  int preservatives(Product p) => p.review!.preservatives.length;
  final least = items.map(additives).reduce(min);
  final fewest = items.map(preservatives).reduce(min);
  final leaders = items
      .where((p) => additives(p) == least && preservatives(p) == fewest)
      .toList();
  if (leaders.isEmpty) {
    return skip('Daha az katkı içeren üründe daha çok koruyucu var.');
  }
  if (leaders.length > 1) {
    return (
      leaders: leaders,
      reason: leaders.length == items.length
          ? 'Katkı ve koruyucu sayıları aynı.'
          : '${leaders.length} ürün aynı sayılarla önde.',
    );
  }
  final others = items.where((p) => p != leaders.first);
  final gap = others.map(additives).reduce(min) - least;
  final difference = preservatives(others.first) - fewest;
  final reason = others.length == 1
      ? [
          gap == 0 ? 'Katkı sayısı aynı' : '$gap daha az katkı',
          difference == 0
              ? 'Koruyucu sayısı aynı'
              : '$difference daha az koruyucu',
        ].join(' · ')
      : gap > 0
      ? 'En yakın üründen $gap daha az katkı'
      : 'Katkı sayısı eşit olanlar arasında en az koruyucu';
  return (leaders: leaders, reason: reason);
}

class QuickComparison extends StatelessWidget {
  const QuickComparison(this.products, this.account, this.onOpen, {super.key});
  final List<Product> products;
  final Account account;
  final ValueChanged<Product> onOpen;

  @override
  Widget build(BuildContext context) {
    final result = compareLabels(products);
    final winner = result.leaders.length == 1 ? result.leaders.first : null;
    const green = Color(0xff14532d);
    Widget row(Product p) {
      final lead = p == winner;
      return InkWell(
        onTap: () => onOpen(p),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            children: [
              if (p.image.isNotEmpty) ...[
                SizedBox.square(
                  dimension: lead ? 64 : 44,
                  child: ProductImage(p, account),
                ),
                const SizedBox(width: 10),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (winner == null &&
                        result.leaders.length < products.length &&
                        result.leaders.contains(p))
                      const Text('Eş lider', style: TextStyle(color: green)),
                    Text(
                      '${p.brand} · ${p.name}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: lead ? 18 : 15,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Wrap(
                      spacing: 8,
                      children: [
                        Text(
                          p.canRank
                              ? '${p.review!.items.length} katkı · ${p.review!.preservatives.length} koruyucu'
                              : 'Etiket doğrulanmadı',
                        ),
                        Text(p.serving),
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

    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 0,
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ColoredBox(
            color: winner != null
                ? const Color(0xffecf9ee)
                : const Color(0xfff4f4f5),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      if (winner != null) ...[
                        const Icon(Icons.emoji_events_outlined, color: green),
                        const SizedBox(width: 6),
                      ],
                      Expanded(
                        child: Text(
                          winner != null
                              ? 'Kazanan ürün'
                              : result.leaders.isEmpty
                              ? 'Kazanan belirlenmedi'
                              : 'Berabere',
                          style: const TextStyle(
                            color: green,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (winner != null)
                    row(winner)
                  else
                    const SizedBox(height: 6),
                  Text(
                    result.reason,
                    style: const TextStyle(
                      color: green,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
          for (final p in products)
            if (p != winner) ...[
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: row(p),
              ),
              const Divider(height: 1),
            ],
          const Padding(
            padding: EdgeInsets.all(12),
            child: Text(
              'Etikette eşleşen katkı ve koruyucu türlerine göre.',
              style: TextStyle(fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}
