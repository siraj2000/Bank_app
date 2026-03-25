import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/card_model.dart';
import '../models/transaction_model.dart';
import '../models/user_model.dart';

class StorageService {
  StorageService._();

  static final StorageService instance = StorageService._();

  static const _kIsLoggedIn = 'isLoggedIn';
  static const _kUser = 'user';
  static const _kIsDarkMode = 'isDarkMode';
  static const _kLanguageCode = 'languageCode';
  static const _kCards = 'cards';
  static const _kBalance = 'balance';
  static const _kTransactions = 'transactions';
  static const _kAppPin = 'appPin';

  SharedPreferences? _prefs;

  Future<void> init() async {
    if (_prefs != null) return;
    try {
      _prefs = await SharedPreferences.getInstance();
    } catch (_) {
      // If platform plugin is missing/broken, keep storage disabled.
      _prefs = null;
    }
  }

  bool get isReady => _prefs != null;

  bool _canUsePrefs() => _prefs != null;

  // Generic helpers (for additional persisted features)
  String? readString(String key) {
    if (!_canUsePrefs()) return null;
    return _prefs!.getString(key);
  }

  Future<void> writeString(String key, String value) async {
    if (!_canUsePrefs()) return;
    await _prefs!.setString(key, value);
  }

  bool readBool(String key, {bool defaultValue = false}) {
    if (!_canUsePrefs()) return defaultValue;
    return _prefs!.getBool(key) ?? defaultValue;
  }

  Future<void> writeBool(String key, bool value) async {
    if (!_canUsePrefs()) return;
    await _prefs!.setBool(key, value);
  }

  Future<void> remove(String key) async {
    if (!_canUsePrefs()) return;
    await _prefs!.remove(key);
  }

  // Session
  bool loadIsLoggedIn() {
    if (!_canUsePrefs()) return false;
    return _prefs!.getBool(_kIsLoggedIn) ?? false;
  }

  Future<void> saveSession({required bool isLoggedIn, UserModel? user}) async {
    if (!_canUsePrefs()) return;
    await _prefs!.setBool(_kIsLoggedIn, isLoggedIn);
    if (user == null) {
      await _prefs!.remove(_kUser);
    } else {
      await _prefs!.setString(_kUser, jsonEncode(user.toJson()));
    }
  }

  UserModel? loadUser() {
    if (!_canUsePrefs()) return null;
    final raw = _prefs!.getString(_kUser);
    if (raw == null || raw.isEmpty) return null;
    try {
      return UserModel.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  Future<void> clearSession() async {
    if (!_canUsePrefs()) return;
    await _prefs!.setBool(_kIsLoggedIn, false);
    await _prefs!.remove(_kUser);
  }

  // Settings
  bool loadIsDarkMode() {
    if (!_canUsePrefs()) return false;
    return _prefs!.getBool(_kIsDarkMode) ?? false;
  }

  String? loadLanguageCode() {
    if (!_canUsePrefs()) return null;
    return _prefs!.getString(_kLanguageCode);
  }

  Future<void> saveSettings({
    required bool isDarkMode,
    required String? languageCode,
  }) async {
    if (!_canUsePrefs()) return;
    await _prefs!.setBool(_kIsDarkMode, isDarkMode);
    if (languageCode == null || languageCode.isEmpty) {
      await _prefs!.remove(_kLanguageCode);
    } else {
      await _prefs!.setString(_kLanguageCode, languageCode);
    }
  }

  // Cards
  List<CardModel> loadCards() {
    if (!_canUsePrefs()) return [];
    final raw = _prefs!.getString(_kCards);
    if (raw == null || raw.isEmpty) return [];
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      return list
          .whereType<Map>()
          .map((e) => CardModel.fromJson(Map<String, dynamic>.from(e)))
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> saveCards(List<CardModel> cards) async {
    if (!_canUsePrefs()) return;
    final raw = jsonEncode(cards.map((e) => e.toJson()).toList());
    await _prefs!.setString(_kCards, raw);
  }

  // Balance
  double? loadBalance() {
    if (!_canUsePrefs()) return null;
    if (!_prefs!.containsKey(_kBalance)) return null;
    return _prefs!.getDouble(_kBalance);
  }

  Future<void> saveBalance(double balance) async {
    if (!_canUsePrefs()) return;
    await _prefs!.setDouble(_kBalance, balance);
  }

  // Transactions
  List<TransactionModel> loadTransactions() {
    if (!_canUsePrefs()) return [];
    final raw = _prefs!.getString(_kTransactions);
    if (raw == null || raw.isEmpty) return [];
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      return list
          .whereType<Map>()
          .map((e) => TransactionModel.fromJson(Map<String, dynamic>.from(e)))
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> saveTransactions(List<TransactionModel> transactions) async {
    if (!_canUsePrefs()) return;
    final raw = jsonEncode(transactions.map((e) => e.toJson()).toList());
    await _prefs!.setString(_kTransactions, raw);
  }

  // App PIN
  String? loadAppPin() {
    if (!_canUsePrefs()) return null;
    return _prefs!.getString(_kAppPin);
  }

  Future<void> saveAppPin(String pin) async {
    if (!_canUsePrefs()) return;
    await _prefs!.setString(_kAppPin, pin);
  }

  Future<void> clearAppPin() async {
    if (!_canUsePrefs()) return;
    await _prefs!.remove(_kAppPin);
  }

  // Full reset
  Future<void> clearAll() async {
    if (!_canUsePrefs()) return;
    await _prefs!.clear();
  }
}
