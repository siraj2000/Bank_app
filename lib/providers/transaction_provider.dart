import 'package:flutter/material.dart';
import '../models/transaction_model.dart';
import '../services/fake_bank_service.dart';
import '../services/storage_service.dart';

class TransactionProvider extends ChangeNotifier {
  final List<TransactionModel> _transactions = [];

  List<TransactionModel> get transactions => List.unmodifiable(_transactions);

  void initFromStorage(StorageService storage) {
    final saved = storage.loadTransactions();
    if (saved.isNotEmpty) {
      _transactions
        ..clear()
        ..addAll(saved);
      return;
    }

    _transactions
      ..clear()
      ..addAll(FakeBankService().seedTransactions());
    StorageService.instance.saveTransactions(_transactions);
  }

  void addTransaction(TransactionModel transaction) {
    _transactions.insert(0, transaction);
    StorageService.instance.saveTransactions(_transactions);
    notifyListeners();
  }
}
