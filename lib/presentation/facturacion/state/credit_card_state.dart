import 'package:flutter_riverpod/flutter_riverpod.dart';

class CreditCardState {
  final String cardNumber;
  final String expiryDate;
  final String cvv;
  final bool isValid;

  CreditCardState({
    this.cardNumber = '',
    this.expiryDate = '',
    this.cvv = '',
    this.isValid = false,
  });

  CreditCardState copyWith({
    String? cardNumber,
    String? expiryDate,
    String? cvv,
    bool? isValid,
  }) {
    return CreditCardState(
      cardNumber: cardNumber ?? this.cardNumber,
      expiryDate: expiryDate ?? this.expiryDate,
      cvv: cvv ?? this.cvv,
      isValid: isValid ?? this.isValid,
    );
  }

  // Valida que los campos no estén vacíos
  bool validate() {
    return cardNumber.isNotEmpty && expiryDate.isNotEmpty && cvv.isNotEmpty;
  }
}

class CreditCardStateNotifier extends StateNotifier<CreditCardState> {
  CreditCardStateNotifier() : super(CreditCardState());

  void updateCardNumber(String value) {
    state = state.copyWith(
      cardNumber: value,
      isValid: state.validate(),
    );
  }

  void updateExpiryDate(String value) {
    state = state.copyWith(
      expiryDate: value,
      isValid: state.validate(),
    );
  }

  void updateCvv(String value) {
    state = state.copyWith(
      cvv: value,
      isValid: state.validate(),
    );
  }
}

final creditCardStateNotifierProvider = StateNotifierProvider.autoDispose<CreditCardStateNotifier, CreditCardState>(
  (ref) => CreditCardStateNotifier(),
);