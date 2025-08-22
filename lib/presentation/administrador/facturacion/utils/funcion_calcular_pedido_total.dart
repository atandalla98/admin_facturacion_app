
import '../../../../data/models/order/producto_detalle_order.dart';
import '../models/order_total.dart';

OrderTotal calculateOrderTotalCart(List<ProductoDetalleOrder> cart) {
  final initialOrderTotal = OrderTotal(
    subtotalConIVA: '0',
    subtotalSinIVA: '0',
    pvpReal: '0',
    impuestoIVA: '0',
    impuestoICE: '0',
    impuestoIRBPNR: '0',
    subtotal: '0',
    totalImpuestos: '0',
    descuento: '0',
    total: '0',
  );

  return cart.fold(initialOrderTotal, (orderTotal, cartItem) {
    final productOrder = cartItem;
    if (productOrder != null) {
      final subtotal = double.parse(productOrder.subtotal);
      final impuestos = double.parse(productOrder.impuestos);

      if (impuestos != 0) {
        orderTotal.subtotalConIVA =
            (double.parse(orderTotal.subtotalConIVA) + subtotal).toString();
      } else {
        orderTotal.subtotalSinIVA =
            (double.parse(orderTotal.subtotalSinIVA) + subtotal).toString();
      }

      //Subtotales finales
      final subtotalG = formatCurrencyDoubleProduct(double.parse(orderTotal.subtotalConIVA)) + formatCurrencyDoubleProduct(double.parse(orderTotal.subtotalSinIVA));
      final subtotalFinal = subtotalG.toString();

      //Totales finales
      final totalImpuestos = double.parse(orderTotal.totalImpuestos) + impuestos;

      final totalSuma = subtotalG + totalImpuestos;
      final total = formatCurrencyDoubleProduct(totalSuma).toString();

      return OrderTotal(
        subtotalConIVA: orderTotal.subtotalConIVA,
        subtotalSinIVA: orderTotal.subtotalSinIVA,
        pvpReal:
            (double.parse(orderTotal.pvpReal) + double.parse(productOrder.pvpr))
                .toString(),
        impuestoIVA: (double.parse(orderTotal.impuestoIVA) +
                double.parse(impuestos.toString()))
            .toString(),
        impuestoICE: (double.parse(orderTotal.impuestoICE) + 0).toString(),
        impuestoIRBPNR: (double.parse(orderTotal.impuestoIRBPNR) + 0).toString(),
        subtotal: subtotalFinal,
        totalImpuestos: (double.parse(orderTotal.totalImpuestos) + double.parse(impuestos.toString())).toString(),
        descuento: (double.parse(orderTotal.descuento) +
                double.parse(productOrder.descVal))
            .toString(),
        total:
            total
      );
    } else {
      return orderTotal;
    }
  });
}

String formatCurrencyProduct(double value) {
  double roundedValue = (value * 100).round() / 100;
  return '\$${roundedValue.toStringAsFixed(2)}';
}

double formatCurrencyDoubleProduct(double value) {
  double roundedValue = (value * 100).round() / 100;
  return roundedValue;
}
