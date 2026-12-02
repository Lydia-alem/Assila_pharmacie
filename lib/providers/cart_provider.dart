import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/product.dart';

class CartItem {
  final Product product;
  int quantity;
  CartItem({required this.product, this.quantity = 1});
  double get lineTotal => product.price * quantity;
}

class CartState {
  final List<CartItem> items;
  CartState(this.items);

  double get total => items.fold(0, (s, i) => s + i.lineTotal);
  int get itemCount => items.fold(0, (s, i) => s + i.quantity);
  bool get isEmpty => items.isEmpty;

  /// Backend body for POST /orders.php
  List<Map<String, dynamic>> toApiItems() => items
      .map((i) => {'product_id': i.product.id, 'quantity': i.quantity})
      .toList();
}

class CartNotifier extends StateNotifier<CartState> {
  CartNotifier() : super(CartState([]));

  void add(Product product, {int qty = 1}) {
    final existing = state.items.where((i) => i.product.id == product.id).toList();
    if (existing.isNotEmpty) {
      final available = product.quantity;
      final next = (existing.first.quantity + qty).clamp(1, available);
      existing.first.quantity = next;
      state = CartState([...state.items]);
    } else {
      if (product.quantity <= 0) return;
      state = CartState([...state.items, CartItem(product: product, quantity: qty)]);
    }
  }

  void increment(int productId) {
    for (final i in state.items) {
      if (i.product.id == productId) {
        if (i.quantity < i.product.quantity) i.quantity++;
      }
    }
    state = CartState([...state.items]);
  }

  void decrement(int productId) {
    for (final i in state.items) {
      if (i.product.id == productId) {
        if (i.quantity > 1) i.quantity--;
      }
    }
    state = CartState([...state.items]);
  }

  void remove(int productId) {
    state = CartState(state.items.where((i) => i.product.id != productId).toList());
  }

  void clear() => state = CartState([]);
}

final cartProvider = StateNotifierProvider<CartNotifier, CartState>(
      (ref) => CartNotifier(),
);