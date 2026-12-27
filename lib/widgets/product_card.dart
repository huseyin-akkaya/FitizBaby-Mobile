import 'package:flutter/material.dart';

import '../models/product.dart';
import '../account.dart';

class ProductImage extends StatelessWidget {
  const ProductImage(
    this.product,
    this.account, {
    this.detail = false,
    super.key,
  });
  final bool detail;
  final Product product;
  final Account? account;

  @override
  Widget build(BuildContext context) {
    final path = product.image;
    final personal = path.startsWith('/api/v1/products/');
    final fallback = Text(product.emoji, style: const TextStyle(fontSize: 44));
    if (!personal && !path.startsWith('/images/products/')) return fallback;
    final origin = personal ? Account.base : Account.origin;
    final label = '${product.brand} · ${product.name}';
    final bundled =
        !personal &&
        !product.userProvided &&
        RegExp(r'^[0-9]+$').hasMatch(product.id);
    Widget remote(Widget backup) => Image.network(
      '$origin$path',
      fit: BoxFit.contain,
      semanticLabel: label,
      headers: personal && account?.cookie != null
          ? {'Cookie': account!.cookie!}
          : null,
      errorBuilder: (_, _, _) => backup,
      frameBuilder: (_, child, frame, _) => frame == null ? backup : child,
    );
    if (!bundled) return remote(fallback);
    // Catalogue IDs are permanent. A newer server item may not yet be bundled.
    final preview = Image.asset(
      'assets/products/${product.id}.webp',
      fit: BoxFit.contain,
      semanticLabel: label,
      errorBuilder: (_, _, _) => detail ? fallback : remote(fallback),
    );
    return detail ? remote(preview) : preview;
  }
}

class ProductCard extends StatelessWidget {
  final Account? account;
  final Product product;
  final bool isFavorite;
  final VoidCallback onFavoritePressed;
  final VoidCallback onTap;

  const ProductCard({
    super.key,
    required this.product,
    this.account,
    required this.isFavorite,
    required this.onFavoritePressed,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 1,
      color: Colors.white,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  Container(
                    height: 126,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    alignment: Alignment.center,
                    padding: const EdgeInsets.all(8),
                    child: ProductImage(product, account),
                  ),
                  Positioned(
                    right: 2,
                    top: 2,
                    child: IconButton(
                      onPressed: onFavoritePressed,
                      icon: Icon(
                        isFavorite
                            ? Icons.favorite_rounded
                            : Icons.favorite_border_rounded,
                        color: isFavorite
                            ? Colors.redAccent
                            : const Color(0xFF71717A),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                product.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
              Text(
                '${product.brand} · ${product.serving}',
                style: const TextStyle(fontSize: 12, color: Color(0xFF71717A)),
              ),
              const SizedBox(height: 8),
              if (product.review case final review?) ...[
                Text(
                  review.summary,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: review.declared
                        ? const Color(0xff92400e)
                        : const Color(0xff52525b),
                  ),
                ),
                if (review.signals.isNotEmpty)
                  Text(
                    [
                      ...review.signals.take(2),
                      if (review.signals.length > 2)
                        '+${review.signals.length - 2}',
                    ].join(' · '),
                    semanticsLabel: review.signals.join(', '),
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xff92400e),
                    ),
                  ),
                const SizedBox(height: 6),
              ],
              const Spacer(),
              Row(
                children: [
                  Expanded(
                    child: _Value(
                      text: '${product.calories ?? '—'}',
                      label: 'kcal',
                    ),
                  ),
                  Expanded(
                    child: _Value(
                      text: '${product.protein ?? '—'} g',
                      label: 'Protein',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: onTap,
                  child: const Text('Detay'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Value extends StatelessWidget {
  final String text;
  final String label;
  const _Value({required this.text, required this.label});

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Text(text, style: const TextStyle(fontWeight: FontWeight.w800)),
      Text(
        label,
        style: const TextStyle(fontSize: 10, color: Color(0xFF71717A)),
      ),
    ],
  );
}
