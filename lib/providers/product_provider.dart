import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/product.dart';
import '../services/api_service.dart';

// Fetch products from API
final productListProvider =
FutureProvider.autoDispose<List<Product>>((ref) async {
  return await ApiService.fetchProducts();
});

// Search query state
final searchQueryProvider = StateProvider<String>((ref) => '');

// Filtered list based on search query
final filteredProductsProvider = Provider.autoDispose<List<Product>>((ref) {
  final asyncProducts = ref.watch(productListProvider);
  final products = asyncProducts.asData?.value ?? <Product>[];
  final query = ref.watch(searchQueryProvider).toLowerCase();

  if (query.isEmpty) return products;
  return products
      .where((p) => p.name.toLowerCase().contains(query))
      .toList();
});