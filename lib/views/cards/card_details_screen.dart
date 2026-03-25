import 'package:bank/views/widgets/flippable_visa_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../controllers/card_controller.dart';
import '../../core/constants/app_colors.dart';
import '../../core/utils/app_formatters.dart';
import '../../l10n/app_localizations.dart';
import '../../providers/card_provider.dart';
import '../../services/card_generator_service.dart';
import '../widgets/custom_button.dart';

class CardDetailsScreen extends StatelessWidget {
  final String cardId;

  const CardDetailsScreen({super.key, required this.cardId});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CardProvider>();
    final card = provider.getCardById(cardId);
    final theme = Theme.of(context);
    final cardColor = theme.colorScheme.surface;
    final isDark = theme.brightness == Brightness.dark;
    final l10n = context.l10n;

    if (card == null) {
      return Scaffold(
        appBar: AppBar(
          title: Text(l10n.cardDetails, style: theme.textTheme.titleLarge),
        ),
        body: Center(child: Text(l10n.cardNotFound)),
      );
    }

    final controller = CardController(
      provider: context.read<CardProvider>(),
      generatorService: CardGeneratorService(),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.cardDetails, style: theme.textTheme.titleLarge),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 30),
        child: Column(
          children: [
            Hero(
              tag: 'card_${card.id}',
              child: Material(
                color: Colors.transparent,
                child: FlippableVisaCard(card: card),
              ),
            ),
            const SizedBox(height: 20),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: AppColors.border),
                boxShadow: isDark
                    ? []
                    : [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.03),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.cardInformation,
                    style: theme.textTheme.titleLarge?.copyWith(fontSize: 18),
                  ),
                  const SizedBox(height: 16),
                  _InfoTile(
                    icon: Icons.person_outline_rounded,
                    label: l10n.cardHolder,
                    value: card.cardHolderName,
                  ),
                  const SizedBox(height: 14),
                  _InfoTile(
                    icon: Icons.credit_card_rounded,
                    label: l10n.cardNumber,
                    value: AppFormatters.maskedCard(
                      card.cardNumber,
                      visible: card.isVisible,
                    ),
                  ),
                  const SizedBox(height: 14),
                  _InfoTile(
                    icon: Icons.calendar_month_rounded,
                    label: l10n.expiryDate,
                    value: card.expiryDate,
                  ),
                  const SizedBox(height: 14),
                  _InfoTile(
                    icon: Icons.lock_outline_rounded,
                    label: l10n.cvv,
                    value: card.isVisible ? card.cvv : '***',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: AppColors.border),
                boxShadow: isDark
                    ? []
                    : [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.03),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.cardControls,
                    style: theme.textTheme.titleLarge?.copyWith(fontSize: 18),
                  ),
                  const SizedBox(height: 16),

                  _ControlStatusBox(
                    icon: card.isFrozen
                        ? Icons.lock_rounded
                        : Icons.check_circle_rounded,
                    title: l10n.cardStatus,
                    value: card.isFrozen ? l10n.frozen : l10n.activeStatus,
                    color: card.isFrozen ? AppColors.danger : AppColors.success,
                  ),
                  const SizedBox(height: 12),
                  _ControlStatusBox(
                    icon: card.isVisible
                        ? Icons.visibility_rounded
                        : Icons.visibility_off_rounded,
                    title: l10n.dataVisibility,
                    value: card.isVisible ? l10n.shown : l10n.hidden,
                    color: AppColors.warning,
                  ),
                  const SizedBox(height: 12),
                  _ControlStatusBox(
                    icon: Icons.account_balance_wallet_outlined,
                    title: l10n.spendingLimit,
                    value: AppFormatters.currency(card.limit),
                    color: AppColors.primary,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            CustomButton(
              title: card.isVisible ? l10n.hideCardData : l10n.showCardData,
              onPressed: () => controller.showOrHideCardData(card.id),
              icon: card.isVisible
                  ? Icons.visibility_off_rounded
                  : Icons.visibility_rounded,
            ),

            const SizedBox(height: 12),

            CustomButton(
              title: card.isFrozen ? l10n.unfreezeCard : l10n.freezeCard,
              onPressed: () => controller.freezeOrUnfreezeCard(card.id),
              icon: card.isFrozen
                  ? Icons.lock_open_rounded
                  : Icons.lock_rounded,
              backgroundColor: card.isFrozen
                  ? AppColors.success
                  : AppColors.primary,
            ),

            const SizedBox(height: 12),

            CustomButton(
              title: l10n.deleteCard,
              onPressed: () {
                controller.removeCard(card.id);
                Navigator.pop(context);
              },
              icon: Icons.delete_outline_rounded,
              isOutlined: true,
              foregroundColor: AppColors.danger,
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.10),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(icon, color: AppColors.primary, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            label,
            style: theme.textTheme.bodyMedium?.copyWith(fontSize: 14),
          ),
        ),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.end,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.titleMedium,
          ),
        ),
      ],
    );
  }
}

class _ControlStatusBox extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final Color color;

  const _ControlStatusBox({
    required this.icon,
    required this.title,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color.withOpacity(0.16)),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: color.withOpacity(0.14),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: theme.textTheme.bodyMedium?.copyWith(fontSize: 14),
            ),
          ),
          Text(
            value,
            style: theme.textTheme.titleMedium?.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}
