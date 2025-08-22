import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../domain/domain.dart';
import '../../../domain/entity/credit_card.dart';
import '../../administrador/home/models/producto_api_model.dart';
import '../../administrador/settingsSRI/models/forma_pago.dart';
import 'credit_card_state.dart';

class PaymentState {
  final double subtotal;
  final double ivaTotal;
  final double total;
  final String? selectedPaymentMethod;
  final String? codigo;
  final CreditCardState? creditCardState;

  PaymentState({
    this.subtotal = 0.0,
    this.ivaTotal = 0.0,
    this.total = 0.0,
    this.selectedPaymentMethod,
    this.codigo,
    this.creditCardState,
  });

  PaymentState copyWith({
    double? subtotal,
    double? ivaTotal,
    double? total,
    String? selectedPaymentMethod,
    String? codigo,
    CreditCardState? creditCardState,
  }) {
    return PaymentState(
      subtotal: subtotal ?? this.subtotal,
      ivaTotal: ivaTotal ?? this.ivaTotal,
      total: total ?? this.total,
      selectedPaymentMethod:
          selectedPaymentMethod ?? this.selectedPaymentMethod,
      codigo: codigo ?? this.codigo,
      creditCardState: creditCardState ?? this.creditCardState,
    );
  }
}

class PaymentStateNotifier extends StateNotifier<PaymentState> {
  PaymentStateNotifier() : super(PaymentState());

  void calculateTotal(List<ProductoApiModel> productosSeleccionados,
      Map<ProductoApiModel, int> cantidades) {
    double subtotal = 0.0;
    double ivaTotal = 0.0;
    double total = 0.0;
    double ivaquemado = 12;

    for (var producto in productosSeleccionados) {
      final cantidad = cantidades[producto] ?? 1;
      final precio = double.parse(producto.preciosAgencias.precio);
      final iva = ivaquemado / 100;

      final subtotalProducto = precio * cantidad;
      final ivaProducto = subtotalProducto * iva;

      subtotal += subtotalProducto;
      ivaTotal += ivaProducto;
    }

    total = subtotal + ivaTotal;

    state =
        state.copyWith(subtotal: subtotal, ivaTotal: ivaTotal, total: total);
  }

  // Actualiza el método de pago y resetea los datos de la tarjeta si no es "Tarjeta"
  void updatePaymentMethod(FormaPagoSRIDataModel forma) {
    if (forma.nombre != 'TARJETA') {
      // Reiniciar los datos de la tarjeta si cambia de "Tarjeta" a otro método de pago
      state = state.copyWith(creditCardState: CreditCardState());
    }
    state = state.copyWith(
        selectedPaymentMethod: forma.nombre, codigo: forma.codigo);
  }

  // Actualizar los detalles de la tarjeta
  void updateCreditCard(String cardNumber, String expiryDate, String cvv) {
    final creditCardState = CreditCardState(
      cardNumber: cardNumber,
      expiryDate: expiryDate,
      cvv: cvv,
      isValid: CreditCardState(
        cardNumber: cardNumber,
        expiryDate: expiryDate,
        cvv: cvv,
      ).validate(),
    );
    state = state.copyWith(creditCardState: creditCardState);
  }
}

final paymentStateNotifierProvider =
    StateNotifierProvider.autoDispose<PaymentStateNotifier, PaymentState>(
        (ref) {
  return PaymentStateNotifier();
});
