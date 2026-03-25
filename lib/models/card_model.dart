class CardModel {
  final String id;
  final String cardHolderName;
  final String cardNumber;
  final String expiryDate;
  final String cvv;
  final double limit;
  final String? pin;
  bool isFrozen;
  bool isVisible;

  CardModel({
    required this.id,
    required this.cardHolderName,
    required this.cardNumber,
    required this.expiryDate,
    required this.cvv,
    required this.limit,
    this.pin,
    this.isFrozen = false,
    this.isVisible = false,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'cardHolderName': cardHolderName,
      'cardNumber': cardNumber,
      'expiryDate': expiryDate,
      'cvv': cvv,
      'limit': limit,
      'pin': pin,
      'isFrozen': isFrozen,
      'isVisible': isVisible,
    };
  }

  factory CardModel.fromJson(Map<String, dynamic> json) {
    return CardModel(
      id: json['id'] as String,
      cardHolderName: json['cardHolderName'] as String,
      cardNumber: json['cardNumber'] as String,
      expiryDate: json['expiryDate'] as String,
      cvv: json['cvv'] as String,
      limit: (json['limit'] as num).toDouble(),
      pin: json['pin'] as String?,
      isFrozen: json['isFrozen'] as bool? ?? false,
      isVisible: json['isVisible'] as bool? ?? false,
    );
  }
}
