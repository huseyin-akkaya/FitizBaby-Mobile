import 'package:flutter/material.dart';

import '../models/product.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({super.key});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int cartCount = 0;

  @override
  Widget build(BuildContext context) {
    final product = ModalRoute.of(context)!.settings.arguments as Product;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ürün Detayı'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Badge(
              label: Text('$cartCount'),
              child: const Icon(Icons.shopping_bag_outlined),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 220,
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFFE8F7ED),
                borderRadius: BorderRadius.circular(26),
              ),
              alignment: Alignment.center,
              child: Text(product.emoji, style: const TextStyle(fontSize: 100)),
            ),
            const SizedBox(height: 22),
            Chip(
              label: Text(product.category),
              backgroundColor: const Color(0xFFE8F7ED),
              side: BorderSide.none,
            ),
            const SizedBox(height: 8),
            Text(
              product.name,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900),
            ),
            Text(
              product.brand,
              style: const TextStyle(fontSize: 15, color: Color(0xFF71717A)),
            ),
            const SizedBox(height: 16),
            Text(
              product.description,
              style: const TextStyle(
                fontSize: 16,
                height: 1.5,
                color: Color(0xFF52525B),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              '100 g için besin değerleri',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 12),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 2.25,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              children: [
                _MacroTile(
                  label: 'Kalori',
                  value: '${product.calories} kcal',
                  color: const Color(0xFFFFF7D6),
                ),
                _MacroTile(
                  label: 'Protein',
                  value: '${product.protein} g',
                  color: const Color(0xFFE8F7ED),
                ),
                _MacroTile(
                  label: 'Karbonhidrat',
                  value: '${product.carbs} g',
                  color: const Color(0xFFEFF6FF),
                ),
                _MacroTile(
                  label: 'Şeker',
                  value: '${product.sugar} g',
                  color: const Color(0xFFFFF1F2),
                ),
                _MacroTile(
                  label: 'Yağ',
                  value: '${product.fat} g',
                  color: const Color(0xFFF3E8FF),
                ),
              ],
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () {
                  setState(() => cartCount++);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Ürün sepete eklendi.')),
                  );
                },
                icon: const Icon(Icons.add_shopping_cart_rounded),
                label: Text(
                  cartCount == 0 ? 'Sepete Ekle' : 'Sepette $cartCount adet',
                ),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  textStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MacroTile extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  const _MacroTile({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            value,
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
          ),
          Text(
            label,
            style: const TextStyle(fontSize: 12, color: Color(0xFF52525B)),
          ),
        ],
      ),
    );
  }
}
