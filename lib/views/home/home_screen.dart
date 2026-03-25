import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../l10n/app_localizations.dart';
import '../../providers/auth_provider.dart';
import '../../providers/balance_provider.dart';
import '../../providers/card_provider.dart';
import '../../providers/notification_provider.dart';
import '../../providers/transaction_provider.dart';
import '../analytics/analytics_screen.dart';
import '../cards/cards_screen.dart';
import '../notifications/notifications_screen.dart';
import '../transactions/transactions_screen.dart';
import '../transfer/transfer_screen.dart';
import '../widgets/balance_card.dart';
import '../widgets/transaction_tile.dart';
import '../widgets/visa_card_widget.dart';
import '../../core/utils/app_routes.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().user;
    final balance = context.watch<BalanceProvider>().balance;
    final transactions = context.watch<TransactionProvider>().transactions;
    final cards = context.watch<CardProvider>().cards;
    final unread = context.watch<NotificationProvider>().unreadCount;
    final theme = Theme.of(context);
    final cardColor = theme.colorScheme.surface;
    final isDark = theme.brightness == Brightness.dark;
    final l10n = context.l10n;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _HomeHeader(
                userName: user?.name ?? l10n.userFallback,
                unreadCount: unread,
              ),
              const SizedBox(height: 20),
              BalanceCard(balance: balance),
              const SizedBox(height: 22),
              if (cards.isNotEmpty) ...[
                _SectionHeader(
                  title: l10n.yourMainCard,
                  actionText: l10n.seeAll,
                ),
                const SizedBox(height: 12),
                GestureDetector(
                  onTap: () {
                    Navigator.of(
                      context,
                    ).push(slideFadeRoute(const CardsScreen()));
                  },
                  child: VisaCardWidget(card: cards.first),
                ),
                const SizedBox(height: 22),
              ],
              _SectionTitle(title: l10n.quickActions),
              const SizedBox(height: 12),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.25,
                children: [
                  _QuickActionCard(
                    title: l10n.cards,
                    subtitle: l10n.manageCards,
                    icon: Icons.credit_card_rounded,
                    iconBg: AppColors.primary.withOpacity(0.12),
                    iconColor: AppColors.primary,
                    onTap: () {
                      Navigator.of(
                        context,
                      ).push(slideFadeRoute(const CardsScreen()));
                    },
                  ),
                  _QuickActionCard(
                    title: l10n.transfer,
                    subtitle: l10n.sendMoney,
                    icon: Icons.send_rounded,
                    iconBg: AppColors.success.withOpacity(0.12),
                    iconColor: AppColors.success,
                    onTap: () {
                      Navigator.of(
                        context,
                      ).push(slideFadeRoute(const TransferScreen()));
                    },
                  ),
                  _QuickActionCard(
                    title: l10n.transactions,
                    subtitle: l10n.activity,
                    icon: Icons.receipt_long_rounded,
                    iconBg: AppColors.warning.withOpacity(0.12),
                    iconColor: AppColors.warning,
                    onTap: () {
                      Navigator.of(
                        context,
                      ).push(slideFadeRoute(const TransactionsScreen()));
                    },
                  ),
                  _QuickActionCard(
                    title: l10n.analytics,
                    subtitle: l10n.insights,
                    icon: Icons.bar_chart_rounded,
                    iconBg: AppColors.secondary.withOpacity(0.12),
                    iconColor: AppColors.secondary,
                    onTap: () {
                      Navigator.of(
                        context,
                      ).push(slideFadeRoute(const AnalyticsScreen()));
                    },
                  ),
                ],
              ),
              const SizedBox(height: 24),
              _SectionHeader(
                title: l10n.recentTransactions,
                actionText: l10n.seeAll,
                onTap: () {
                  Navigator.of(
                    context,
                  ).push(slideFadeRoute(const TransactionsScreen()));
                },
              ),
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppColors.border),
                  boxShadow: isDark
                      ? []
                      : [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.02),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                ),
                child: transactions.isEmpty
                    ? Padding(
                        padding: const EdgeInsets.symmetric(vertical: 24),
                        child: Center(
                          child: Text(
                            l10n.noTransactionsYet,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      )
                    : Column(
                        children: transactions
                            .take(4)
                            .map((item) => TransactionTile(transaction: item))
                            .toList(),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HomeHeader extends StatelessWidget {
  final String userName;
  final int unreadCount;

  const _HomeHeader({required this.userName, required this.unreadCount});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cardColor = theme.colorScheme.surface;
    final l10n = context.l10n;

    return Row(
      children: [
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.10),
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Icon(Icons.person_rounded, color: AppColors.primary),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.welcomeBackShort,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontSize: 13,
                  color: AppColors.textMedium,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                userName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.headlineMedium?.copyWith(fontSize: 24),
              ),
            ],
          ),
        ),
        InkWell(
          onTap: () {
            Navigator.of(
              context,
            ).push(slideFadeRoute(const NotificationsScreen()));
          },
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.border),
                ),
                child: Icon(
                  Icons.notifications_none_rounded,
                  color: theme.colorScheme.onSurface,
                ),
              ),
              if (unreadCount > 0)
                Positioned(
                  top: -4,
                  right: -4,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.danger,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      unreadCount > 99 ? '99+' : '$unreadCount',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final String actionText;
  final VoidCallback? onTap;

  const _SectionHeader({
    required this.title,
    required this.actionText,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: theme.textTheme.titleLarge?.copyWith(fontSize: 18)),
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 4, vertical: 4),
            child: Text(
              actionText,
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 18),
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final VoidCallback onTap;

  const _QuickActionCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cardColor = theme.colorScheme.surface;
    final isDark = theme.brightness == Brightness.dark;

    return Material(
      color: cardColor,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AppColors.border),
            boxShadow: isDark
                ? []
                : [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.02),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(icon, color: iconColor),
              ),
              const Spacer(),
              Text(
                title,
                style: theme.textTheme.titleMedium?.copyWith(fontSize: 16),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: theme.textTheme.bodyMedium?.copyWith(fontSize: 13),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
