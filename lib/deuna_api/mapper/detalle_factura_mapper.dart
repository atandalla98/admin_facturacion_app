// mapeo_detalles.dart

import '../../data/models/order/producto_detalle_order.dart';
import '../../presentation/facturacion/models/factura_api_model.dart';

List<Detalle> mapearDetalles(List<ProductoDetalleOrder> detallesPago) {
  return detallesPago.map((producto) {
    return Detalle(
      idProducto: producto.codigo,
      cantidadProducto: double.tryParse(producto.cantidadCaja) ?? 0.0,
      precioProducto: double.tryParse(producto.precioCaja) ?? 0.0,
      ivaPorcentaje: double.tryParse(producto.ivaPorcentaje) ?? 0.0,
      valorSubtotalProducto: double.tryParse(producto.subtotal) ?? 0.0,
      valorDescuentoProducto: double.tryParse(producto.descVal) ?? 0.0,
      valorImpuestoProducto: double.tryParse(producto.impuestos) ?? 0.0,
      valorTotalProducto: double.tryParse(producto.total) ?? 0.0,
      porcentajeDescuentoProducto: double.tryParse(producto.desc) ?? 0.0,
      costoProducto: double.tryParse(producto.costo) ?? 0.0,
      precioFinalProducto: double.tryParse(producto.precioFinal) ?? 0.0,
      tipoPromocion: "P",
      codigoPromocion: "" //POR EL MOMENTO VACIO
    );
  }).toList();
}
