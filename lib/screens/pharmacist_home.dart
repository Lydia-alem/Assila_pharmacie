import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../l10n/app_localizations.dart';
import 'pharmacist_products_tab.dart';
import 'profile_screen.dart';
import 'settings_screen.dart';

class PharmacistHome extends ConsumerStatefulWidget {
  const PharmacistHome({super.key});

  @override
  ConsumerState<PharmacistHome> createState() => _PharmacistHomeState();
}

class _PharmacistHomeState extends ConsumerState<PharmacistHome> {
  int _index = 0;

  static const _tabs = [
    PharmacistProductsTab(),
    ProfileScreen(showAppBar: false),
    SettingsScreen(showAppBar: false),
  ];

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);

    return Scaffold(
      body: IndexedStack(index: _index, children: _tabs),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        indicatorColor: Colors.teal.withOpacity(0.15),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.inventory_2_outlined),
            selectedIcon:
            const Icon(Icons.inventory_2, color: Colors.teal),
            label: l.t('dashboard'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.person_outline),
            selectedIcon: const Icon(Icons.person, color: Colors.teal),
            label: l.t('profile'),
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