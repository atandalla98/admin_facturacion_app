
 // 1. Estados Screen Facturacion Productos. 

// Estados para la pantalla de facturación
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../domain/domain.dart';
import '../../administrador/home/models/producto_api_model.dart';
import '../../administrador/home/widgets/detalle_pago/detalle_pago_modelo.dart';
import '../../administrador/home/widgets/detalle_pago/detalle_pago_service.dart';

final selectedClientIdProvider = StateProvider<String?>((ref) {
  // Inicializamos selectedClientId como null; se actualizará en ClienteSelector
  return null;
});


final productosSeleccionadosProvider = StateNotifierProvider<ProductosSeleccionadosNotifier, List<ProductoApiModel >>((ref) => ProductosSeleccionadosNotifier(ref));
class ProductosSeleccionadosNotifier extends StateNotifier<List<ProductoApiModel >> {
  final Ref ref;

  ProductosSeleccionadosNotifier(this.ref) : super([]);

  void addProducto(ProductoApiModel  producto) {
    if (!state.any((p) => p.idProducto == producto.idProducto)) {
      state = [...state, producto];
      // No es necesario llamar a _actualizarDetalles
    }
  }

  void removeProducto(ProductoApiModel  producto) {
    state = state.where((p) => p.idProducto != producto.idProducto).toList();
    ref.read(cantidadesProvider.notifier).removeProducto(producto);
    // No es necesario llamar a _actualizarDetalles
  }
}

final cantidadesProvider = StateNotifierProvider<CantidadesNotifier, Map<ProductoApiModel, int>>((ref) => CantidadesNotifier(ref));
class CantidadesNotifier extends StateNotifier<Map<ProductoApiModel, int>> {
  final Ref ref;

  CantidadesNotifier(this.ref) : super({});

  void setCantidad(ProductoApiModel producto, int cantidad) {
    state = {
      ...state,
      producto: cantidad,
    };
    // No es necesario llamar a _actualizarDetalles
  }

  void removeProducto(ProductoApiModel producto) {
    state.remove(producto);
    state = {...state}; // Trigger update
    // No es necesario llamar a _actualizarDetalles
  }
}

// Calculo totales por producto
final calculoTotalesProvider = FutureProvider.family<DetallePagoModelo, ProductoApiModel>((ref, producto) async {
  final cantidades = ref.watch(cantidadesProvider);
  final cantidad = cantidades[producto] ?? 1;

  return DetallePagoService.calcularTotales(ref, producto, cantidad);
});


// Detalles Pago
final detallesPagoProvider = FutureProvider<List<DetallePagoModelo>>((ref) async {
  final productos = ref.watch(productosSeleccionadosProvider);
  final cantidades = ref.watch(cantidadesProvider);

  List<DetallePagoModelo> detallesTotales = [];

  for (var producto in productos) {
    final cantidad = cantidades[producto] ?? 1;

    // Calcula los detalles usando el modelo DetallePagoModelo
    final detalleProducto = await DetallePagoService.calcularTotales(ref, producto, cantidad);
    detallesTotales.add(detalleProducto);
  }

  return detallesTotales;
});

// TotalImpuestosSRI
final totalImpuestosProvider = StateProvider<List<TotalImpuestoModelo>>((ref) => []);
// 
final impuestosByProductoProvider = StateProvider<List<ImpuestoModelo>>((ref) => []);


// Provider detalle total

final totalPagoProvider = Provider<DetallePagoTotal>((ref) {
  final detalles = ref.watch(detallesPagoProvider).asData?.value ?? [];

  double subtotal = 0.0;
  double subtotalConIVA = 0.0;
  double subtotalSinIVA = 0.0;
  double pvpReal = 0.0;
  double impuestoIVA = 0.0;
  double impuestoICE = 0.0;
  double impuestoIRBPNR = 0.0;
  double totalImpuestos = 0.0;
  double total = 0.0;

  for (var detalle in detalles) {
    subtotal += detalle.subtotal;
    subtotalConIVA += detalle.subtotalConIVA;
    subtotalSinIVA += detalle.subtotalSinIVA;
    pvpReal += detalle.pvpReal;
    impuestoIVA += detalle.impuestoIVA;
    impuestoICE += detalle.impuestoICE;
    impuestoIRBPNR += detalle.impuestoIRBPNR;
    totalImpuestos += detalle.totalImpuestos;

    total += detalle.total;
  }

  return DetallePagoTotal(
    subtotalConIVA: subtotalConIVA.toStringAsFixed(2),
    subtotalSinIVA: subtotalSinIVA.toStringAsFixed(2),
    pvpReal: pvpReal.toStringAsFixed(2),
    impuestoIVA: impuestoIVA.toStringAsFixed(2),
    impuestoICE: impuestoICE.toStringAsFixed(2),
    impuestoIRBPNR: impuestoIRBPNR.toStringAsFixed(2),
    totalImpuestos: totalImpuestos.toStringAsFixed(2),
    subtotal: subtotal.toStringAsFixed(2),
    total: total.toStringAsFixed(2),
  );
});


void resetProviders(WidgetRef ref) {
  // Resetea el cliente seleccionado a null
  ref.read(selectedClientIdProvider.notifier).state = null;

  // Resetea la lista de productos seleccionados a una lista vacía
  ref.read(productosSeleccionadosProvider.notifier).state = [];

  // Resetea las cantidades de productos a un mapa vacío
  ref.read(cantidadesProvider.notifier).state = {};
}



class DetallePagoTotal {
  String subtotalConIVA;
  String subtotalSinIVA;
  String pvpReal;
  String impuestoIVA;
  String impuestoICE;
  String impuestoIRBPNR;
  String totalImpuestos;
  String subtotal;
  String total;

  DetallePagoTotal({
    required this.subtotalConIVA,
    required this.subtotalSinIVA,
    required this.pvpReal,
    required this.impuestoIVA,
    required this.impuestoICE,
    required this.impuestoIRBPNR,
    required this.totalImpuestos,
    required this.subtotal,
    required this.total,
  });
}

