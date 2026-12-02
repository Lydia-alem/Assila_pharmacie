import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../l10n/app_localizations.dart';
import '../models/product.dart';
import '../providers/cart_provider.dart';
import '../services/api_service.dart';

class ProductDetailsScreen extends ConsumerWidget {
  final Product product;
  const ProductDetailsScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(product.name),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                height: 140,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.teal.shade50,
                  borderRadius: BorderRadius.circular(16),
                ),
                clipBehavior: Clip.antiAlias,
                child: product.imageUrl == null || product.imageUrl!.isEmpty
                    ? const Icon(Icons.medication,
                    size: 80, color: Colors.teal)
                    : Image.network(
                  ApiService.productImageUrl(product.imageUrl!),
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const Icon(
                    Icons.medication,
                    size: 80,
                    color: Colors.teal,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(product.name,
                style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 10),
            Text(product.description,
                style: TextStyle(color: Colors.grey.shade700)),
            const Divider(height: 30),
            _row(l.t('price'), '${product.price.toStringAsFixed(2)} DA'),
            _row(l.t('quantity'), '${product.quantity}'),
            _row(
                l.t('status'),
                product.quantity > 0
                    ? l.t('available')
                    : l.t('out_of_stock')),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: FilledButton.icon(
                onPressed: product.quantity > 0
                    ? () {
                  ref.read(cartProvider.notifier).add(product);
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      SnackBar(
                        duration: const Duration(seconds: 1),
                        content: Text(l.t('added_to_cart',
                            args: {'name': product.name})),
                      ),
                    );
                }
                    : null,
                icon: const Icon(Icons.add_shopping_cart),
                label: Text(product.quantity > 0
                    ? l.t('add_to_cart')
                    : l.t('out_of_stock')),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _row(String label, String value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: const TextStyle(fontWeight: FontWeight.w600)),
        Text(value),
      ],
    ),
  );
}