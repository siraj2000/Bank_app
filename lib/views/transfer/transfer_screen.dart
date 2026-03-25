import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../controllers/transfer_controller.dart';
import '../../core/constants/app_colors.dart';
import '../../core/utils/validators.dart';
import '../../l10n/app_localizations.dart';
import '../../providers/balance_provider.dart';
import '../../providers/notification_provider.dart';
import '../../providers/transaction_provider.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';

class TransferScreen extends StatefulWidget {
  const TransferScreen({super.key});

  @override
  State<TransferScreen> createState() => _TransferScreenState();
}

class _TransferScreenState extends State<TransferScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _receiverController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _noteController = TextEditingController();

  bool _isLoading = false;

  @override
  void dispose() {
    _receiverController.dispose();
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _submitTransfer() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    final controller = TransferController(
      balanceProvider: context.read<BalanceProvider>(),
      transactionProvider: context.read<TransactionProvider>(),
      notificationProvider: context.read<NotificationProvider>(),
    );

    final bool success = controller.transfer(
      receiver: _receiverController.text.trim(),
      amount: double.parse(_amountController.text.trim()),
      note: _noteController.text,
    );

    await Future.delayed(const Duration(milliseconds: 500));

    if (!mounted) return;

    setState(() {
      _isLoading = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: success ? AppColors.success : AppColors.danger,
        content: Text(
          success
              ? context.l10n.transferSuccessful
              : context.l10n.insufficientBalance,
        ),
      ),
    );

    if (success) {
      _receiverController.clear();
      _amountController.clear();
      _noteController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    final balance = context.watch<BalanceProvider>().balance;
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.transferMoney,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.textDark,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 30),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _TransferBalanceCard(balance: balance),
              const SizedBox(height: 18),
              const _TransferHeaderCard(),
              const SizedBox(height: 18),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  children: [
                    CustomTextField(
                      controller: _receiverController,
                      hintText: l10n.receiverName,
                      icon: Icons.person_outline_rounded,
                      validator: (value) =>
                          Validators.requiredField(value, l10n.receiver),
                    ),
                    const SizedBox(height: 16),
                    CustomTextField(
                      controller: _amountController,
                      hintText: l10n.amount,
                      icon: Icons.attach_money_rounded,
                      keyboardType: TextInputType.number,
                      validator: Validators.amount,
                    ),
                    const SizedBox(height: 16),
                    CustomTextField(
                      controller: _noteController,
                      hintText: l10n.transferNote,
                      icon: Icons.edit_note_rounded,
                      validator: null,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              const _RecentRecipientsSection(),
              const SizedBox(height: 24),
              _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : CustomButton(
                      title: l10n.sendMoney,
                      onPressed: _submitTransfer,
                      icon: Icons.send_rounded,
                    ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TransferBalanceCard extends StatelessWidget {
  final double balance;

  const _TransferBalanceCard({required this.balance});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primary, AppColors.secondary],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(26),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.availableBalance,
            style: TextStyle(
              color: Colors.white.withOpacity(0.75),
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '\$${balance.toStringAsFixed(2)}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class _TransferHeaderCard extends StatelessWidget {
  const _TransferHeaderCard();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.quickTransfer,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            l10n.quickTransferDesc,
            style: const TextStyle(color: AppColors.textMedium, height: 1.5),
          ),
        ],
      ),
    );
  }
}

class _RecentRecipientsSection extends StatelessWidget {
  const _RecentRecipientsSection();

  @override
  Widget build(BuildContext context) {
    final recipients = [
      _RecipientItem(name: 'Omar', icon: Icons.person),
      _RecipientItem(name: 'Lina', icon: Icons.person),
      _RecipientItem(name: 'Adam', icon: Icons.person),
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.l10n.recentRecipients,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: recipients.map((item) {
              return Column(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Icon(item.icon, color: AppColors.primary),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    item.name,
                    style: const TextStyle(
                      color: AppColors.textMedium,
                      fontSize: 13,
                    ),
                  ),
                ],
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class _RecipientItem {
  final String name;
  final IconData icon;

  _RecipientItem({required this.name, required this.icon});
}
