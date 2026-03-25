import '../models/transaction_model.dart';
import '../providers/balance_provider.dart';
import '../providers/notification_provider.dart';
import '../providers/transaction_provider.dart';
import '../services/notification_service.dart';
import '../services/storage_service.dart';
import '../models/app_notification.dart';

class TransferController {
  final BalanceProvider balanceProvider;
  final TransactionProvider transactionProvider;
  final NotificationProvider? notificationProvider;

  TransferController({
    required this.balanceProvider,
    required this.transactionProvider,
    this.notificationProvider,
  });

  bool transfer({
    required String receiver,
    required double amount,
    String? note,
  }) {
    final success = balanceProvider.withdraw(amount);
    if (!success) return false;

    transactionProvider.addTransaction(
      TransactionModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: 'Transfer to $receiver',
        amount: amount,
        date: DateTime.now(),
        type: 'debit',
        category: 'Transfer',
        note: (note ?? '').trim().isEmpty ? null : note!.trim(),
      ),
    );

    NotificationService.instance.showTransferComplete(receiver, amount);
    notificationProvider?.addNotification(
      StorageService.instance,
      AppNotification(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: 'Transfer Complete',
        body: 'Sent $amount to $receiver.',
        type: 'transfer',
        createdAt: DateTime.now(),
      ),
    );

    return true;
  }
}
