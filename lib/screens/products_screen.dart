import 'package:flutter/material.dart';

import '../data/product_data.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  String searchText = '';
  String selectedCategory = 'Tümü';
  final Set<int> favoriteIds = {};

  List<String> get categories => [
    'Tümü',
    ...{...products.map((item) => item.category)},
  ];

  List<Product> get filteredProducts {
    return products.where((product) {
      final text = '${product.name} ${product.brand}'.toLowerCase();
      final matchesSearch = text.contains(searchText.toLowerCase());
      final matchesCategory =
          selectedCategory == 'Tümü' || product.category == selectedCategory;
      return matchesSearch && matchesCategory;
    }).toList();
  }

  void toggleFavorite(int productId) {
    setState(() {
      favoriteIds.contains(productId)
          ? favoriteIds.remove(productId)
          : favoriteIds.add(productId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Ürünler',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Chip(
              avatar: const Icon(
                Icons.favorite_rounded,
                size: 18,
                color: Colors.redAccent,
              ),
              label: Text('${favoriteIds.length}'),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              onChanged: (value) => setState(() => searchText = value),
              decoration: InputDecoration(
                hintText: 'Ürün veya marka ara...',
                prefixIcon: const Icon(Icons.search_rounded),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          SizedBox(
            height: 52,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final category = categories[index];
                return ChoiceChip(
                  label: Text(category),
                  selected: selectedCategory == category,
                  onSelected: (_) =>
                      setState(() => selectedCategory = category),
                );
              },
            ),
          ),
          Expanded(
            child: filteredProducts.isEmpty
                ? const Center(child: Text('Aramana uygun ürün bulunamadı.'))
                : GridView.builder(
                    padding: const EdgeInsets.all(16),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.67,
                        ),
                    itemCount: filteredProducts.length,
                    itemBuilder: (context, index) {
                      final product = filteredProducts[index];
                      return ProductCard(
                        product: product,
                        isFavorite: favoriteIds.contains(product.id),
                        onFavoritePressed: () => toggleFavorite(product.id),
                        onTap: () => Navigator.pushNamed(
                          context,
                          '/detail',
                          arguments: product,
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
