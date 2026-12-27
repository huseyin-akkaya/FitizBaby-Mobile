import 'package:flutter/material.dart';

import '../account.dart';
import 'product_detail_screen.dart';
import 'meals.dart';
import '../models/product.dart';
import '../widgets/catalog_picker.dart';
import '../widgets/product_card.dart';
import '../widgets/turkish_input.dart';

class ProductsScreen extends StatefulWidget {
  final Account account;
  final bool allowWebEntry;
  const ProductsScreen({
    super.key,
    required this.account,
    this.allowWebEntry = false,
  });

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  String selectedCategory = 'Tümü';

  Account get account => widget.account;
  List<Product> get products => account.products;
  Set<String> get favoriteIds => account.favorites;
  final selected = <String>{};
  String mode = 'Katalog', brand = 'Tümü';
  bool highProteinOnly = false;
  bool fewestFirst = false;
  Set<String> hiddenSignals = {};
  final search = TextEditingController();
  final searchFocus = FocusNode();
  @override
  void dispose() {
    searchFocus.dispose();
    search.dispose();
    super.dispose();
  }

  List<String> get categories => [
    'Tümü',
    ...{...products.map((item) => item.category)},
  ];

  List<Product> get filteredProducts {
    final query = searchKey(search.text);
    final filtered = products.where((product) {
      if (mode == 'Favoriler' && !favoriteIds.contains(product.id)) {
        return false;
      }
      if (brand != 'Tümü' && product.brand != brand) return false;
      if (highProteinOnly && (product.protein ?? 0) < 10) return false;
      if (hiddenSignals.isNotEmpty) {
        final label = product.review;
        if (!product.canRank ||
            label == null ||
            (hiddenSignals.contains('Koruyucu') && label.declared) ||
            label.signals.any(hiddenSignals.contains)) {
          return false;
        }
      }
      final text = searchKey(
        '${product.name} ${product.brand} ${product.family}',
      );
      final matchesSearch = text.contains(query);
      final matchesCategory =
          selectedCategory == 'Tümü' || product.category == selectedCategory;
      return matchesSearch && matchesCategory;
    }).toList();
    if (fewestFirst) filtered.sort(Product.compareAdditives);
    return filtered;
  }

  Future<void> filterLabels() async {
    searchFocus.unfocus();
    final options = {
      'Koruyucu',
      for (final product in products) ...?product.review?.signals,
    };
    final next = await showCatalogPicker(
      context,
      title: 'Etiket filtresi',
      note:
          'Seçtiğin ifadelerle eşleşen ürünler ve doğrulanmamış etiketler gizlenir. Güncel ambalajı da kontrol et.',
      options: [
        for (final signal in options)
          (id: signal, title: signal, description: null),
      ],
      initial: hiddenSignals,
      action: 'Uygula',
    );
    if (mounted && next != null) setState(() => hiddenSignals = next);
  }

  void open(Widget page) =>
      Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Listenable.merge([account, search]),
    builder: (context, _) {
      final results = filteredProducts;
      return Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: true,
          title: Text(mode, maxLines: 1, overflow: TextOverflow.ellipsis),
          actions: [
            if (products.any((p) => p.canRank))
              IconButton(
                tooltip: 'Etiket filtresi',
                onPressed: filterLabels,
                icon: Badge.count(
                  count: hiddenSignals.length,
                  isLabelVisible: hiddenSignals.isNotEmpty,
                  child: const Icon(Icons.tune),
                ),
              ),
            PopupMenuButton<String>(
              tooltip: 'Hesap ve sayfalar',
              onSelected: (value) {
                if (value == 'Ürün ekle') {
                  Navigator.pop(context, true);
                  return;
                }
                if (value == 'Çıkış') {
                  Navigator.popUntil(context, (route) => route.isFirst);
                  return;
                }
                if (value == 'Öğünler') {
                  open(Meals(account));
                  return;
                }
                setState(() {
                  mode = value;
                  search.clear();
                  brand = selectedCategory = 'Tümü';
                  highProteinOnly = false;
                  fewestFirst = false;
                  hiddenSignals = {};
                });
              },
              itemBuilder: (_) => [
                for (final label in [
                  'Katalog',
                  if (widget.allowWebEntry) 'Ürün ekle',
                  'Favoriler',
                  'Öğünler',
                  'Beslenme asistanı',
                  'Çıkış',
                ])
                  PopupMenuItem(value: label, child: Text(label)),
              ],
            ),
          ],
        ),
        body: LayoutBuilder(
          builder: (context, bounds) {
            final compact = bounds.maxHeight < 330;
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                  child: TextField(
                    controller: search,
                    focusNode: searchFocus,
                    decoration: InputDecoration(
                      hintText: mode == 'Beslenme asistanı'
                          ? 'Anahtar kelime'
                          : 'Ürün veya marka ara...',
                      prefixIcon: const Icon(Icons.search_rounded),
                      suffixIcon: PopupMenuButton<bool>(
                        tooltip: 'Sıralama',
                        initialValue: fewestFirst,
                        icon: Icon(
                          Icons.sort,
                          color: fewestFirst ? Colors.green : null,
                        ),
                        onSelected: (value) =>
                            setState(() => fewestFirst = value),
                        itemBuilder: (_) => [
                          CheckedPopupMenuItem(
                            value: false,
                            checked: !fewestFirst,
                            child: const Text('Katalog sırası'),
                          ),
                          CheckedPopupMenuItem(
                            value: true,
                            checked: fewestFirst,
                            child: const Text('En az katkı eşleşmesi'),
                          ),
                        ],
                      ),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                if (bounds.maxHeight > 165)
                  ListenableBuilder(
                    listenable: searchFocus,
                    builder: (_, _) => searchFocus.hasFocus
                        ? TurkishKeys(controller: search)
                        : const SizedBox.shrink(),
                  ),
                if (!compact)
                  SizedBox(
                    height: 64,
                    child: ListView.separated(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 5,
                      ),
                      scrollDirection: Axis.horizontal,
                      itemCount: categories.length + 2,
                      separatorBuilder: (_, _) => const SizedBox(width: 8),
                      itemBuilder: (context, index) {
                        if (index == 0) {
                          return PopupMenuButton<String>(
                            onSelected: (v) => setState(() => brand = v),
                            itemBuilder: (_) => [
                              for (final b in {
                                'Tümü',
                                ...products.map((p) => p.brand),
                              })
                                PopupMenuItem(value: b, child: Text(b)),
                            ],
                            child: Chip(label: Text('Marka · $brand')),
                          );
                        }
                        if (index == 1) {
                          return FilterChip(
                            label: const Text('Protein ≥ 10 g'),
                            selected: highProteinOnly,
                            onSelected: (v) =>
                                setState(() => highProteinOnly = v),
                          );
                        }
                        final category = categories[index - 2];
                        return ChoiceChip(
                          label: Text(category),
                          selected: selectedCategory == category,
                          onSelected: (_) =>
                              setState(() => selectedCategory = category),
                        );
                      },
                    ),
                  ),
                if (!compact && selected.isNotEmpty)
                  FilledButton(
                    onPressed: selected.length < 2
                        ? null
                        : () => open(
                            Comparison(account, List.unmodifiable(selected)),
                          ),
                    child: Text('Karşılaştır (${selected.length}/4)'),
                  ),
                Expanded(
                  child: results.isEmpty
                      ? Center(
                          child: SingleChildScrollView(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Text(
                                  'Aramana uygun ürün bulunamadı.',
                                  textAlign: TextAlign.center,
                                ),
                                if (widget.allowWebEntry &&
                                    mode != 'Favoriler') ...[
                                  const SizedBox(height: 8),
                                  OutlinedButton.icon(
                                    onPressed: () =>
                                        Navigator.pop(context, true),
                                    icon: const Icon(Icons.add),
                                    label: const Text('Ürün ekle'),
                                  ),
                                  const Text(
                                    'Ambalajdaki bilgileri gir. Ürün yalnızca hesabına eklenir.',
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ],
                            ),
                          ),
                        )
                      : LayoutBuilder(
                          builder: (context, constraints) {
                            const horizontalPadding = 16.0;
                            const gap = 12.0;
                            final minCardWidth = MediaQuery.textScalerOf(
                              context,
                            ).scale(140);
                            final columns =
                                constraints.maxWidth >=
                                    horizontalPadding * 2 +
                                        gap +
                                        minCardWidth * 2
                                ? 2
                                : 1;

                            return ListView.separated(
                              padding: const EdgeInsets.all(horizontalPadding),
                              itemCount:
                                  (results.length + columns - 1) ~/ columns,
                              separatorBuilder: (_, _) =>
                                  const SizedBox(height: gap),
                              itemBuilder: (context, row) {
                                final start = row * columns;
                                return IntrinsicHeight(
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      for (
                                        var column = 0;
                                        column < columns;
                                        column++
                                      ) ...[
                                        if (column != 0)
                                          const SizedBox(width: gap),
                                        Expanded(
                                          child: start + column < results.length
                                              ? _productCard(
                                                  results[start + column],
                                                )
                                              : const SizedBox.shrink(),
                                        ),
                                      ],
                                    ],
                                  ),
                                );
                              },
                            );
                          },
                        ),
                ),
              ],
            );
          },
        ),
      );
    },
  );
  Widget _productCard(Product product) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Expanded(
        child: ProductCard(
          product: product,
          account: account,
          isFavorite: favoriteIds.contains(product.id),
          onFavoritePressed: () => favorite(context, account, product),
          onTap: () => open(ProductDetailScreen(account, product.id)),
        ),
      ),
      FilterChip(
        label: const Text('Kıyasla'),
        selected: selected.contains(product.id),
        onSelected: selected.length == 4 && !selected.contains(product.id)
            ? null
            : (v) => setState(() {
                if (v) {
                  selected.add(product.id);
                } else {
                  selected.remove(product.id);
                }
              }),
      ),
    ],
  );
}
