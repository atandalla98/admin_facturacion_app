class CreditCardModel {
  final String cardNumber;
  final String expiryDate;
  final String cvv;

  CreditCardModel({
    required this.cardNumber,
    required this.expiryDate,
    required this.cvv,
  });

  bool isValid() {
    return cardNumber.isNotEmpty && expiryDate.isNotEmpty && cvv.isNotEmpty;
  }
}
