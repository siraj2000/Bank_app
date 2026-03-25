import '../models/transaction_model.dart';

class FakeBankService {
  List<TransactionModel> seedTransactions() {
    return [
      TransactionModel(
        id: '1',
        title: 'Netflix Subscription',
        amount: 15.99,
        date: DateTime.now().subtract(const Duration(days: 1)),
        type: 'debit',
        category: 'Subscription',
        fromCard: true,
      ),
      TransactionModel(
        id: '2',
        title: 'Salary',
        amount: 1800,
        date: DateTime.now().subtract(const Duration(days: 2)),
        type: 'credit',
        category: 'Income',
      ),
      TransactionModel(
        id: '3',
        title: 'Coffee Shop',
        amount: 8.50,
        date: DateTime.now().subtract(const Duration(days: 3)),
        type: 'debit',
        category: 'Food',
        fromCard: true,
      ),
    ];
  }
}
