import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../l10n/app_localizations.dart';
import '../providers/cart_provider.dart';
import 'client_products_tab.dart';
import 'cart_screen.dart';
import 'orders_screen.dart';
import 'settings_screen.dart';

class ClientHome extends ConsumerStatefulWidget {
  const ClientHome({super.key});

  @override
  ConsumerState<ClientHome> createState() => _ClientHomeState();
}

class _ClientHomeState extends ConsumerState<ClientHome> {
  int _index = 0;

  static const _tabs = [
    ClientProductsTab(),
    CartScreen(),
    OrdersScreen(),
    SettingsScreen(showAppBar: false),
  ];

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final cartCount = ref.watch(cartProvider).itemCount;

    return Scaffold(
      body: IndexedStack(index: _index, children: _tabs),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        indicatorColor: Colors.teal.withOpacity(0.15),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home, color: Colors.teal),
            label: l.t('welcome'),
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: cartCount > 0,
              label: Text('$cartCount'),
              child: const Icon(Icons.shopping_cart_outlined),
            ),
            selectedIcon: Badge(
              isLabelVisible: cartCount > 0,
              label: Text('$cartCount'),
              child: const Icon(Icons.shopping_cart, color: Colors.teal),
            ),
            label: l.t('my_cart'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.receipt_long_outlined),
            selectedIcon:
            const Icon(Icons.receipt_long, color: Colors.teal),
            label: l.t('my_orders'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.settings_outlined),
            selectedIcon: const Icon(Icons.settings, color: Colors.teal),
            label: l.t('settings'),
          ),
        ],
      ),
    );
  }
}