import 'package:admin_facturacion_app/data/models/factura/producto_factura.dart';

import '../models/order/producto_detalle_order.dart';
import '../../presentation/administrador/home/widgets/detalle_pago/detalle_pago_modelo.dart';
import '../models/order/order.dart';
import '../models/order/producto_order.dart';

abstract interface class OrderRepository {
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
  });
  
}
