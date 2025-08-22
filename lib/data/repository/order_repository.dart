import 'package:admin_facturacion_app/data/models/factura/producto_factura.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/order/producto_detalle_order.dart';
import '../../presentation/administrador/home/widgets/detalle_pago/detalle_pago_modelo.dart';
import '../data/order_data_source.dart';
import '../interfaces/order_interface.dart';
import '../models/order/order.dart';
import '../models/order/producto_order.dart';

class _OrderRepository implements OrderRepository {
  const _OrderRepository(
    this.contentDataSource,
  );

  final OrderRepository contentDataSource;

  @override
  Future<OrderDataModel?> createOrder({
    required String idUsuario,
    required String idCliente,
    required String subtotal,
    required String numeroFactura,
    required String idEmpresa,
    required String pvpReal,
    required String totalImpuestos,
    required String total,
    required String formaPago,
    required List<ProductoOrderDataModel> listaProductosConCantidad,
    required List<ProductoDetalleOrder> detallesPago,
    required bool isEnabled,
  }) {
    return contentDataSource.createOrder(
      idCliente: idCliente,
      subtotal: subtotal,
      idUsuario: idUsuario,
      numeroFactura: numeroFactura,
      idEmpresa: idEmpresa,
      pvpReal: pvpReal,
      totalImpuestos: totalImpuestos,
      total: total,
      formaPago: formaPago,
      listaProductosConCantidad: listaProductosConCantidad,
      detallesPago: detallesPago,
      isEnabled: isEnabled,
    );
  }
}


final orderRepositoryProvider = Provider<OrderRepository>(
  (ref) => _OrderRepository(
    ref.watch(orderDataSourceProvider),
  ),
);
