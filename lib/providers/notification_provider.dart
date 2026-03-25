import 'dart:convert';

import 'package:flutter/material.dart';

import '../models/app_notification.dart';
import '../services/storage_service.dart';

class NotificationProvider extends ChangeNotifier {
  static const _kNotifications = 'notifications';

  final List<AppNotification> _items = [];

  List<AppNotification> get notifications => List.unmodifiable(_items);

  int get unreadCount => _items.where((n) => !n.isRead).length;

  void initFromStorage(StorageService storage) {
    final raw = storage.readString(_kNotifications);
    if (raw == null || raw.isEmpty) return;
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      _items
        ..clear()
        ..addAll(
          list
              .whereType<Map>()
              .map(
                (e) => AppNotification.fromJson(Map<String, dynamic>.from(e)),
              )
              .toList(),
        );
    } catch (_) {
      // ignore
    }
  }

  Future<void> _persist(StorageService storage) async {
    final raw = jsonEncode(_items.map((e) => e.toJson()).toList());
    await storage.writeString(_kNotifications, raw);
  }

  Future<void> addNotification(
    StorageService storage,
    AppNotification notification,
  ) async {
    _items.insert(0, notification);
    await _persist(storage);
    notifyListeners();
  }

  Future<void> markAllRead(StorageService storage) async {
    for (var i = 0; i < _items.length; i++) {
      _items[i] = _items[i].copyWith(isRead: true);
    }
    await _persist(storage);
    notifyListeners();
  }
}
