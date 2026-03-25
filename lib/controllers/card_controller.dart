import '../models/card_model.dart';
import '../models/app_notification.dart';
import '../providers/card_provider.dart';
import '../providers/notification_provider.dart';
import '../services/card_generator_service.dart';
import '../services/notification_service.dart';
import '../services/storage_service.dart';

class CardController {
  final CardProvider provider;
  final CardGeneratorService generatorService;
  final NotificationProvider? notificationProvider;

  CardController({
    required this.provider,
    required this.generatorService,
    this.notificationProvider,
  });

  void createVirtualCard({required String holderName, required double limit}) {
    final card = CardModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      cardHolderName: holderName,
      cardNumber: generatorService.generateCardNumber(),
      expiryDate: generatorService.generateExpiryDate(),
      cvv: generatorService.generateCVV(),
      limit: limit,
    );

    provider.addCard(card);

    final last4 = _last4(card.cardNumber);
    NotificationService.instance.showCardCreated(last4);
    notificationProvider?.addNotification(
      StorageService.instance,
      AppNotification(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: 'Card Created',
        body: 'Your virtual card •••• $last4 is ready.',
        type: 'card_created',
        createdAt: DateTime.now(),
      ),
    );
  }

  void freezeOrUnfreezeCard(String cardId) {
    provider.toggleFreeze(cardId);
    final card = provider.getCardById(cardId);
    if (card == null) return;

    final last4 = _last4(card.cardNumber);
    NotificationService.instance.showCardFrozen(last4, frozen: card.isFrozen);
    notificationProvider?.addNotification(
      StorageService.instance,
      AppNotification(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: card.isFrozen ? 'Card Frozen' : 'Card Unfrozen',
        body: 'Card •••• $last4 is now ${card.isFrozen ? 'frozen' : 'active'}.',
        type: 'card_frozen',
        createdAt: DateTime.now(),
      ),
    );
  }

  void showOrHideCardData(String cardId) {
    provider.toggleVisibility(cardId);
  }

  void changeLimit(String cardId, double newLimit) {
    provider.updateLimit(cardId, newLimit);
  }

  void removeCard(String cardId) {
    provider.deleteCard(cardId);
  }

  String _last4(String number) {
    final digits = number.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.length < 4) return digits;
    return digits.substring(digits.length - 4);
  }
}
