import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsState {
  final ThemeMode themeMode;
  final Locale locale;
  const SettingsState({required this.themeMode, required this.locale});
}

class SettingsNotifier extends StateNotifier<SettingsState> {
  SettingsNotifier()
      : super(const SettingsState(
    themeMode: ThemeMode.light,
    locale: Locale('en'),
  )) {
    _load();
  }

  static const _kThemeKey = 'theme_mode';
  static const _kLocaleKey = 'locale';

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();

    final themeStr = prefs.getString(_kThemeKey);
    final localeStr = prefs.getString(_kLocaleKey);

    final themeMode = switch (themeStr) {
      'dark' => ThemeMode.dark,
      'light' => ThemeMode.light,
      _ => ThemeMode.system,
    };

    final locale = localeStr != null
        ? Locale(localeStr)
        : const Locale('en');

    state = SettingsState(themeMode: themeMode, locale: locale);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    state = SettingsState(themeMode: mode, locale: state.locale);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kThemeKey, mode.name);
  }

  Future<void> setLocale(Locale locale) async {
    state = SettingsState(themeMode: state.themeMode, locale: locale);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kLocaleKey, locale.languageCode);
  }
}

final settingsProvider =
StateNotifierProvider<SettingsNotifier, SettingsState>(
      (ref) => SettingsNotifier(),
);