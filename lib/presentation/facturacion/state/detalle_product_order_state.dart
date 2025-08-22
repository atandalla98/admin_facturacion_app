import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/models/order/producto_detalle_order.dart';
import '../../administrador/home/service/plan_comercial_service.dart';
import '../../administrador/home/utils/calcular_planes_productos.dart';
import 'detalle_factura_state.dart';

// Provider para calcular un ProductOrder de un solo producto
// final productOrderProvider = Provider.family<ProductoDetalleOrder?, ProductoApiModel>(
//   (ref, producto) {
//     final productosYPlanesState = ref.watch(productosFiltradosNotifierProvider);
//     final cantidades = ref.watch(cantidadesProvider);

//     return productosYPlanesState.when(
//       data: (productosYPlanes) {
//         final cantidad = cantidades[producto] ?? 1;
//         final planInfos = productosYPlanes.planInfoMap[producto.idProducto] ?? [];
//         return calcularPlanesProductos(
//           cantidad: cantidad,
//           producto: producto,
//           planInfos: planInfos,
//         );
//       },
//       loading: () => null,
//       error: (_, __) => null,
//     );
//   },
// );


class ProductOrderListNotifier extends StateNotifier<List<ProductoDetalleOrder>> {
  final Ref ref;

  ProductOrderListNotifier(this.ref) : super([]) {
    _actualizarLista();
  }

  void _actualizarLista() {
    final productosSeleccionados = ref.watch(productosSeleccionadosProvider);
    final cantidades = ref.watch(cantidadesProvider);
    final productosYPlanesState = ref.watch(productosFiltradosNotifierProvider);

    productosYPlanesState.whenData((productosYPlanes) {
      List<ProductoDetalleOrder> nuevaLista = [];

      for (var producto in productosSeleccionados) {
        final cantidad = cantidades[producto] ?? 1;
        final planInfos = productosYPlanes.planInfoMap["${producto.idProducto}"] ?? [];

        // Verificamos si el cálculo devuelve un valor válido antes de agregarlo
        final productOrder = calcularPlanesProductos(
          cantidad: cantidad,
          producto: producto,
          planInfos: planInfos,
        );

        nuevaLista.add(productOrder);
      }
  
        state = nuevaLista;
    });
  }

  void actualizarLista() => _actualizarLista();
}

final productOrderListProvider =
    StateNotifierProvider<ProductOrderListNotifier, List<ProductoDetalleOrder>>(
  (ref) => ProductOrderListNotifier(ref),
);


// Provider para calcular el total de todos los productos en el carrito
final totalProductOrderProvider = Provider<ProductoDetalleOrder>((ref) {
  final productOrders = ref.watch(productOrderListProvider);

  if (productOrders.isEmpty) {
    return ProductoDetalleOrder(
      pvpr: '0',
      codigo: '',
      producto: 'Total',
      cantidadCaja: '0',
      bonificacionCaja: '0',
      precioCaja: '0',
      precioFinal: '0',
      desc: '0',
      descVal: '0',
      impuestos: '0',
      subtotal: '0',
      total: '0',
      costo: '0',
      utilidad: '0',
      subtotalConIVA: '0',
      div: '0',
      ivaCodigo: '0',
      ivaPorcentaje: '0'
    );
  }

  return productOrders.fold(
    ProductoDetalleOrder(
      pvpr: '0',
      codigo: '',
      producto: 'Total',
      cantidadCaja: '0',
      bonificacionCaja: '0',
      precioCaja: '0',
      precioFinal: '0',
      desc: '0',
      descVal: '0',
      impuestos: '0',
      subtotal: '0',
      subtotalConIVA: '0',
      total: '0',
      costo: '0',
      utilidad: '0',
      div: '0',
      ivaCodigo: '0',
      ivaPorcentaje: '0'
    ),
    (orderTotal, productOrder) {
      final subtotal = double.tryParse(productOrder.subtotal) ?? 0.0;
      final subtotalConIva = double.tryParse(productOrder.subtotalConIVA) ?? 0.0;
      final impuestos = double.tryParse(productOrder.impuestos) ?? 0.0;
      final descuento = double.tryParse(productOrder.descVal) ?? 0.0;
      final total = double.tryParse(productOrder.total) ?? 0.0;
      final pvpr = double.tryParse(productOrder.pvpr) ?? 0.0;
      final precioFinal = double.tryParse(productOrder.precioFinal) ?? 0.0;
      final precioCaja = double.tryParse(productOrder.precioCaja) ?? 0.0;
      final bonificacionCaja =
          double.tryParse(productOrder.bonificacionCaja.toString()) ?? 0.0;
  // Obtener el ivaCodigo actual y el del producto
      final currentIvaCodigo = int.tryParse(orderTotal.ivaCodigo) ?? 0;
      final productIvaCodigo = int.tryParse(productOrder.ivaCodigo) ?? 0;

      // Determinar el nuevo ivaCodigo, ignorando los códigos de IVA de 0
      final newIvaCodigo = productIvaCodigo != 0
          ? productIvaCodigo
          : currentIvaCodigo;
      return ProductoDetalleOrder(
        pvpr: (double.parse(orderTotal.pvpr) + pvpr).toStringAsFixed(2),
        codigo: '',
        producto: 'Total',
        cantidadCaja: (int.parse(orderTotal.cantidadCaja) +
                int.parse(productOrder.cantidadCaja))
            .toString(),
        bonificacionCaja:
            (double.parse(orderTotal.bonificacionCaja.toString()) + bonificacionCaja)
                .toStringAsFixed(2),
        precioCaja:
            (double.parse(orderTotal.precioCaja) + precioCaja).toStringAsFixed(2),
        precioFinal: (double.parse(orderTotal.precioFinal) + precioFinal)
            .toStringAsFixed(2),
        desc: '', // No tiene sentido sumar porcentajes directamente
        descVal: (double.parse(orderTotal.descVal) + descuento)
            .toStringAsFixed(2),
        impuestos:
            (double.parse(orderTotal.impuestos) + impuestos).toStringAsFixed(2),
        subtotal:
            (double.parse(orderTotal.subtotal) + subtotal).toStringAsFixed(2),
        subtotalConIVA: (double.parse(orderTotal.subtotalConIVA) + subtotalConIva).toStringAsFixed(2),
        total: (double.parse(orderTotal.total) + total).toStringAsFixed(2),
        costo: '', // No lo estamos sumando en este caso
        utilidad: '', // No lo estamos sumando en este caso
        div: '',
        ivaCodigo: newIvaCodigo.toString(),
        ivaPorcentaje: ''
      );
    },
  );
});
