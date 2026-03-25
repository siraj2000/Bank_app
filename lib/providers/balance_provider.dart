import 'package:flutter/material.dart';

import '../services/storage_service.dart';

class BalanceProvider extends ChangeNotifier {
  double _balance = 2450.75;

  double get balance => _balance;

  void initFromStorage(StorageService storage) {
    _balance = storage.loadBalance() ?? _balance;
  }

  void deposit(double amount) {
    _balance += amount;
    StorageService.instance.saveBalance(_balance);
    notifyListeners();
  }

  bool withdraw(double amount) {
    if (amount > _balance) return false;
    _balance -= amount;
    StorageService.instance.saveBalance(_balance);
    notifyListeners();
    return true;
  }
}
