import 'package:flutter/material.dart';
import '../models/card_model.dart';
import '../services/storage_service.dart';

class CardProvider extends ChangeNotifier {
  final List<CardModel> _cards = [];

  List<CardModel> get cards => List.unmodifiable(_cards);

  void initFromStorage(StorageService storage) {
    _cards
      ..clear()
      ..addAll(storage.loadCards());
  }

  void addCard(CardModel card) {
    _cards.add(card);
    StorageService.instance.saveCards(_cards);
    notifyListeners();
  }

  CardModel? getCardById(String id) {
    try {
      return _cards.firstWhere((card) => card.id == id);
    } catch (_) {
      return null;
    }
  }

  void toggleFreeze(String cardId) {
    final index = _cards.indexWhere((card) => card.id == cardId);
    if (index != -1) {
      _cards[index].isFrozen = !_cards[index].isFrozen;
      StorageService.instance.saveCards(_cards);
      notifyListeners();
    }
  }

  void toggleVisibility(String cardId) {
    final index = _cards.indexWhere((card) => card.id == cardId);
    if (index != -1) {
      _cards[index].isVisible = !_cards[index].isVisible;
      StorageService.instance.saveCards(_cards);
      notifyListeners();
    }
  }

  void updateLimit(String cardId, double newLimit) {
    final index = _cards.indexWhere((card) => card.id == cardId);
    if (index != -1) {
      final oldCard = _cards[index];
      _cards[index] = CardModel(
        id: oldCard.id,
        cardHolderName: oldCard.cardHolderName,
        cardNumber: oldCard.cardNumber,
        expiryDate: oldCard.expiryDate,
        cvv: oldCard.cvv,
        limit: newLimit,
        pin: oldCard.pin,
        isFrozen: oldCard.isFrozen,
        isVisible: oldCard.isVisible,
      );
      StorageService.instance.saveCards(_cards);
      notifyListeners();
    }
  }

  void deleteCard(String cardId) {
    _cards.removeWhere((card) => card.id == cardId);
    StorageService.instance.saveCards(_cards);
    notifyListeners();
  }
}
