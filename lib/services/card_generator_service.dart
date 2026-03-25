import 'dart:math';

class CardGeneratorService {
  final Random _random = Random();

  String generateCardNumber() {
    return '4532 ${_fourDigits()} ${_fourDigits()} ${_fourDigits()}';
  }

  String _fourDigits() {
    return (1000 + _random.nextInt(9000)).toString();
  }

  String generateExpiryDate() {
    final month = (1 + _random.nextInt(12)).toString().padLeft(2, '0');
    final year = (26 + _random.nextInt(5)).toString();
    return '$month/$year';
  }

  String generateCVV() {
    return (100 + _random.nextInt(900)).toString();
  }
}
