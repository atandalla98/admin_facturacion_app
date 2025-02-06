import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../administrador/home/models/product_order.dart';
import '../../administrador/home/models/producto_api_model.dart';
import '../../administrador/home/service/plan_comercial_service.dart';
import '../../administrador/home/utils/calcular_planes_productos.dart';
import 'detalle_factura_state.dart';

// Provider para calcular un ProductOrder de un solo producto
final productOrderProvider = Provider.family<ProductOrder?, ProductoApiModel>(
  (ref, producto) {
    final productosYPlanesState = ref.watch(productosFiltradosNotifierProvider);
    final cantidades = ref.watch(cantidadesProvider);

    return productosYPlanesState.when(
      data: (productosYPlanes) {
        final cantidad = cantidades[producto] ?? 1;
        final planInfos = productosYPlanes.planInfoMap[producto.idProducto] ?? [];
        return calcularPlanesProductos(
          cantidad: cantidad,
          producto: producto,
          planInfos: planInfos,
        );
      },
      loading: () => null,
      error: (_, __) => null,
    );
  },
);


class ProductOrderListNotifier extends StateNotifier<List<ProductOrder>> {
  final Ref ref;

  ProductOrderListNotifier(this.ref) : super([]) {
    // Escuchamos cambios en los productos seleccionados y recalculamos
    ref.listen<List<ProductoApiModel>>(productosSeleccionadosProvider, (_, __) {
      actualizarLista();
    });
    ref.listen<Map<ProductoApiModel, int>>(cantidadesProvider, (_, __) {
      actualizarLista();
    });
    ref.listen<AsyncValue<ProductosYPlanes>>(productosFiltradosNotifierProvider, (_, __) {
      actualizarLista();
    });

    actualizarLista(); // Inicializamos la lista de una vez
  }

  void actualizarLista() {
    final productosSeleccionados = ref.read(productosSeleccionadosProvider);
    final cantidades = ref.read(cantidadesProvider);
    final productosYPlanesState = ref.read(productosFiltradosNotifierProvider);

    productosYPlanesState.whenData((productosYPlanes) {
      final nuevaLista = productosSeleccionados.map((producto) {
        final cantidad = cantidades[producto] ?? 1;
        final planInfos = productosYPlanes.planInfoMap[producto.idProducto] ?? [];

        return calcularPlanesProductos(
          cantidad: cantidad,
          producto: producto,
          planInfos: planInfos,
        );
      }).toList();

      // Aseguramos que la longitud de state sea igual a productosSeleccionados
      state = nuevaLista;
    });
  }
}

final productOrderListProvider =
    StateNotifierProvider<ProductOrderListNotifier, List<ProductOrder>>(
  (ref) => ProductOrderListNotifier(ref),
);


// Provider para calcular el total de todos los productos en el carrito
final totalProductOrderProvider = Provider<double>((ref) {
  final productOrders = ref.watch(productOrderListProvider);
  return productOrders.fold(0.0, (total, order) => total + double.parse(order.total));
});
