import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../providers/product_provider.dart';
import '../widgets/product_card.dart';
import '../services/search_storage.dart';
import 'product_details_screen.dart';

class ClientProductsTab extends ConsumerStatefulWidget {
  const ClientProductsTab({super.key});

  @override
  ConsumerState<ClientProductsTab> createState() => _ClientProductsTabState();
}

class _ClientProductsTabState extends ConsumerState<ClientProductsTab> {
  final _searchCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    SearchStorage.loadSearch().then((value) {
      if (value != null && value.isNotEmpty && mounted) {
        _searchCtrl.text = value;
        ref.read(searchQueryProvider.notifier).state = value;
      }
    });
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final products = ref.watch(filteredProductsProvider);
    final allAsync = ref.watch(productListProvider);
    final user = ref.watch(authProvider);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
        title: Text('${l.t('welcome')}, ${user?.name ?? l.t('client')}'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: _searchCtrl,
              decoration: InputDecoration(
                hintText: l.t('search_hint'),
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              onChanged: (v) {
                ref.read(searchQueryProvider.notifier).state = v;
                SearchStorage.saveSearch(v);
              },
            ),
          ),
          Expanded(
            child: allAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) =>
                  Center(child: Text('${l.t('error_prefix')}: $e')),
              data: (_) {
                if (products.isEmpty) {
                  return Center(child: Text(l.t('no_products')));
                }
                return GridView.builder(
                  padding: const EdgeInsets.all(12),
                  gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.58,
                  ),
                  itemCount: products.length,
                  itemBuilder: (_, i) => ProductCard(
                    product: products[i],
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            ProductDetailsScreen(product: products[i]),
                      ),
                    ),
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