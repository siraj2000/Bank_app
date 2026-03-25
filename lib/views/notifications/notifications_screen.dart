import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../core/utils/app_formatters.dart';
import '../../providers/notification_provider.dart';
import '../../services/storage_service.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<NotificationProvider>();
    final items = provider.notifications;
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.notifications),
        actions: [
          TextButton(
            onPressed: () => provider.markAllRead(StorageService.instance),
            child: Text(l10n.markAllRead),
          ),
        ],
      ),
      body: items.isEmpty
          ? Center(child: Text(l10n.noNotificationsYet))
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: items.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final n = items[index];
                String title;
                String body;

                final last4Match = RegExp(r'(\d{4})').firstMatch(n.body);
                final last4 = last4Match?.group(1) ?? '';

                final amountMatch = RegExp(
                  r'Sent\s+(\$?\d+(?:\.\d+)?)\s+to',
                ).firstMatch(n.body);
                final amount = amountMatch?.group(1) ?? '';

                final receiverMatch = RegExp(r'to\s+(.+)\.').firstMatch(n.body);
                final receiver = receiverMatch?.group(1) ?? '';

                if (n.type == 'card_created') {
                  title = l10n.notificationCardCreatedTitle();
                  body = l10n.notificationCardCreatedBody(last4);
                } else if (n.type == 'card_frozen') {
                  final frozen = n.body.toLowerCase().contains('frozen');
                  title = l10n.notificationCardFrozenTitle(frozen: frozen);
                  body = l10n.notificationCardFrozenBody(
                    last4: last4,
                    frozen: frozen,
                  );
                } else if (n.type == 'transfer') {
                  title = l10n.notificationTransferCompleteTitle();
                  body = l10n.notificationTransferCompleteBody(
                    receiver: receiver,
                    amount: amount,
                  );
                } else {
                  // Fallback for older saved notifications.
                  title = n.title;
                  body = n.body;
                }

                return Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: n.isRead
                          ? Colors.transparent
                          : Theme.of(
                              context,
                            ).colorScheme.primary.withOpacity(0.5),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        n.type.startsWith('card')
                            ? Icons.credit_card
                            : Icons.send,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(body),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        AppFormatters.date(n.createdAt),
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
