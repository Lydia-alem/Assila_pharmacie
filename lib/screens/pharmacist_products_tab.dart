import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../providers/product_provider.dart';
import '../services/api_service.dart';
import 'add_edit_product_screen.dart';

class PharmacistProductsTab extends ConsumerWidget {
  const PharmacistProductsTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final productsAsync = ref.watch(productListProvider);
    final user = ref.watch(authProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text('${l.t('dashboard')} — ${user?.name ?? ''}'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.teal,
        icon: const Icon(Icons.add),
        label: Text(l.t('new_product')),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddEditProductScreen()),
          );
          ref.invalidate(productListProvider);
        },
      ),
      body: productsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('${l.t('error_prefix')}: $e')),
        data: (products) {
          if (products.isEmpty) {
            return Center(child: Text(l.t('no_products_yet')));
          }
          return ListView.separated(
            padding: const EdgeInsets.all(12),
            itemCount: products.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (_, i) {
              final p = products[i];
              return Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.teal.shade100,
                    child: p.imageUrl == null || p.imageUrl!.isEmpty
                        ? const Icon(Icons.medication, color: Colors.teal)
                        : ClipOval(
                      child: Image.network(
                        ApiService.productImageUrl(p.imageUrl!),
                        width: 40,
                        height: 40,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => const Icon(
                          Icons.medication,
                          color: Colors.teal,
                        ),
                      ),
                    ),
                  ),
                  title: Text(p.name,
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(p.description,
                          maxLines: 1, overflow: TextOverflow.ellipsis),
                      Text(
                          '${p.price.toStringAsFixed(2)} DA — ${l.t('qty_short')}: ${p.quantity}'),
                    ],
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.blue),
                        onPressed: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) =>
                                    AddEditProductScreen(product: p)),
                          );
                          ref.invalidate(productListProvider);
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () async {
                          final ok = await showDialog<bool>(
                            context: context,
                            builder: (_) => AlertDialog(
                              title: Text(l.t('delete_product')),
                              content: Text(l.t('remove_confirm',
                                  args: {'name': p.name})),
                              actions: [
                                TextButton(
                                    onPressed: () =>
                                        Navigator.pop(context, false),
                                    child: Text(l.t('cancel'))),
                                FilledButton(
                                    onPressed: () =>
                                        Navigator.pop(context, true),
                                    child: Text(l.t('delete'))),
                              ],
                            ),
                          );
                          if (ok == true) {
                            await ApiService.deleteProduct(p.id!);
                            ref.invalidate(productListProvider);
                          }
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}