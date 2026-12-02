import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../providers/settings_provider.dart';
import 'login_screen.dart';
import 'profile_screen.dart';

class SettingsScreen extends ConsumerWidget {
  final bool showAppBar;
  const SettingsScreen({super.key, this.showAppBar = true});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final settings = ref.watch(settingsProvider);

    final body = ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.brightness_6),
                title: Text(l.t('light_mode')),
                trailing: settings.themeMode == ThemeMode.light
                    ? const Icon(Icons.check, color: Colors.teal)
                    : null,
                onTap: () => ref
                    .read(settingsProvider.notifier)
                    .setThemeMode(ThemeMode.light),
              ),
              ListTile(
                leading: const Icon(Icons.dark_mode),
                title: Text(l.t('dark_mode')),
                trailing: settings.themeMode == ThemeMode.dark
                    ? const Icon(Icons.check, color: Colors.teal)
                    : null,
                onTap: () => ref
                    .read(settingsProvider.notifier)
                    .setThemeMode(ThemeMode.dark),
              ),
              ListTile(
                leading: const Icon(Icons.settings_brightness),
                title: Text(l.t('system_theme')),
                trailing: settings.themeMode == ThemeMode.system
                    ? const Icon(Icons.check, color: Colors.teal)
                    : null,
                onTap: () => ref
                    .read(settingsProvider.notifier)
                    .setThemeMode(ThemeMode.system),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.language),
                title: Text(l.t('english')),
                trailing: settings.locale.languageCode == 'en'
                    ? const Icon(Icons.check, color: Colors.teal)
                    : null,
                onTap: () => ref
                    .read(settingsProvider.notifier)
                    .setLocale(const Locale('en')),
              ),
              ListTile(
                leading: const Icon(Icons.language),
                title: Text(l.t('french')),
                trailing: settings.locale.languageCode == 'fr'
                    ? const Icon(Icons.check, color: Colors.teal)
                    : null,
                onTap: () => ref
                    .read(settingsProvider.notifier)
                    .setLocale(const Locale('fr')),
              ),
              ListTile(
                leading: const Icon(Icons.language),
                title: Text(l.t('arabic')),
                trailing: settings.locale.languageCode == 'ar'
                    ? const Icon(Icons.check, color: Colors.teal)
                    : null,
                onTap: () => ref
                    .read(settingsProvider.notifier)
                    .setLocale(const Locale('ar')),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: ListTile(
            leading: const Icon(Icons.person),
            title: Text(l.t('profile')),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const ProfileScreen(showAppBar: true),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: Text(l.t('logout'),
                style: const TextStyle(color: Colors.red)),
            onTap: () {
              ref.read(authProvider.notifier).state = null;
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                    (_) => false,
              );
            },
          ),
        ),
      ],
    );

    if (!showAppBar) return Scaffold(body: body);

    return Scaffold(
      appBar: AppBar(
        title: Text(l.t('settings')),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: body,
    );
  }
}