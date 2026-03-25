import 'package:flutter/material.dart';

import '../services/storage_service.dart';

class SettingsProvider extends ChangeNotifier {
  bool _isDarkMode = false;
  Locale? _locale;

  bool get isDarkMode => _isDarkMode;
  Locale? get locale => _locale;
  String get languageName =>
      (_locale?.languageCode ?? 'en') == 'ar' ? 'Arabic' : 'English';

  ThemeMode get themeMode => _isDarkMode ? ThemeMode.dark : ThemeMode.light;

  void initFromStorage(StorageService storage) {
    _isDarkMode = storage.loadIsDarkMode();
    final code = storage.loadLanguageCode();
    _locale = (code == null || code.isEmpty) ? null : Locale(code);
  }

  void toggleDarkMode(bool value) {
    _isDarkMode = value;
    StorageService.instance.saveSettings(
      isDarkMode: _isDarkMode,
      languageCode: _locale?.languageCode,
    );
    notifyListeners();
  }

  void changeLanguage(String value) {
    final normalized = value.trim().toLowerCase();
    if (normalized == 'arabic' || normalized == 'ar') {
      _locale = const Locale('ar');
    } else if (normalized == 'english' || normalized == 'en') {
      _locale = const Locale('en');
    } else {
      _locale = null; // fall back to device locale
    }
    StorageService.instance.saveSettings(
      isDarkMode: _isDarkMode,
      languageCode: _locale?.languageCode,
    );
    notifyListeners();
  }
}
