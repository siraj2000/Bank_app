import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../controllers/card_controller.dart';
import '../../core/constants/app_colors.dart';
import '../../core/utils/validators.dart';
import '../../l10n/app_localizations.dart';
import '../../providers/card_provider.dart';
import '../../providers/notification_provider.dart';
import '../../services/card_generator_service.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';

class CreateCardScreen extends StatefulWidget {
  const CreateCardScreen({super.key});

  @override
  State<CreateCardScreen> createState() => _CreateCardScreenState();
}

class _CreateCardScreenState extends State<CreateCardScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _limitController = TextEditingController();

  String _selectedType = 'Online Shopping';
  bool _isOneTimeCard = false;
  bool _isSubmitting = false;

  final List<String> _cardTypes = [
    'Online Shopping',
    'Subscriptions',
    'Daily Payments',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _limitController.dispose();
    super.dispose();
  }

  Future<void> _createCard() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isSubmitting = true;
    });

    final controller = CardController(
      provider: context.read<CardProvider>(),
      generatorService: CardGeneratorService(),
      notificationProvider: context.read<NotificationProvider>(),
    );

    controller.createVirtualCard(
      holderName: _nameController.text.trim(),
      limit: double.parse(_limitController.text.trim()),
    );

    await Future.delayed(const Duration(milliseconds: 500));

    if (!mounted) return;

    setState(() {
      _isSubmitting = false;
    });

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.createCard,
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
              const _HeaderCard(),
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
                      controller: _nameController,
                      hintText: l10n.cardHolderName,
                      icon: Icons.person_outline_rounded,
                      validator: (value) =>
                          Validators.requiredField(value, l10n.name),
                    ),
                    const SizedBox(height: 16),
                    CustomTextField(
                      controller: _limitController,
                      hintText: l10n.spendingLimit,
                      icon: Icons.attach_money_rounded,
                      keyboardType: TextInputType.number,
                      validator: Validators.amount,
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      value: _selectedType,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        prefixIcon: const Icon(Icons.layers_outlined),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(18),
                          borderSide: const BorderSide(color: AppColors.border),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(18),
                          borderSide: const BorderSide(color: AppColors.border),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(18),
                          borderSide: const BorderSide(
                            color: AppColors.primary,
                            width: 1.3,
                          ),
                        ),
                      ),
                      items: _cardTypes.map((type) {
                        return DropdownMenuItem<String>(
                          value: type,
                          child: Text(type),
                        );
                      }).toList(),
                      onChanged: (value) {
                        if (value == null) return;
                        setState(() {
                          _selectedType = value;
                        });
                      },
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: SwitchListTile(
                        value: _isOneTimeCard,
                        contentPadding: EdgeInsets.zero,
                        activeColor: AppColors.primary,
                        title: Text(
                          l10n.oneTimeCard,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: AppColors.textDark,
                          ),
                        ),
                        subtitle: Text(
                          l10n.oneTimeCardSubtitle,
                          style: TextStyle(
                            color: AppColors.textMedium,
                            fontSize: 13,
                          ),
                        ),
                        onChanged: (value) {
                          setState(() {
                            _isOneTimeCard = value;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              _PreviewInfoCard(
                cardType: _selectedType,
                isOneTimeCard: _isOneTimeCard,
              ),

              const SizedBox(height: 24),

              _isSubmitting
                  ? const Center(child: CircularProgressIndicator())
                  : CustomButton(
                      title: l10n.issueVirtualVisa,
                      onPressed: _createCard,
                      icon: Icons.credit_card_rounded,
                    ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeaderCard extends StatelessWidget {
  const _HeaderCard();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.secondary],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(26),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.credit_card_rounded, color: Colors.white, size: 28),
          SizedBox(height: 14),
          Text(
            l10n.createCard,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          Text(
            l10n.createCardHeaderDesc,
            style: const TextStyle(color: Colors.white70, height: 1.5),
          ),
        ],
      ),
    );
  }
}

class _PreviewInfoCard extends StatelessWidget {
  final String cardType;
  final bool isOneTimeCard;

  const _PreviewInfoCard({required this.cardType, required this.isOneTimeCard});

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
        children: [
          _PreviewRow(
            icon: Icons.category_outlined,
            title: l10n.cardType,
            value: cardType,
          ),
          const SizedBox(height: 14),
          _PreviewRow(
            icon: Icons.security_outlined,
            title: l10n.usageMode,
            value: isOneTimeCard ? l10n.oneTimeUse : l10n.reusable,
          ),
          const SizedBox(height: 14),
          _PreviewRow(
            icon: Icons.shield_outlined,
            title: l10n.security,
            value: l10n.virtualProtectionEnabled,
          ),
        ],
      ),
    );
  }
}

class _PreviewRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _PreviewRow({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.08),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(icon, color: AppColors.primary, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(color: AppColors.textMedium, fontSize: 14),
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: AppColors.textDark,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
