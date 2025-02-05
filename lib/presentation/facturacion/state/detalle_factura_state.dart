
 // 1. Estados Screen Facturacion Productos. 

// Estados para la pantalla de facturación
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../domain/domain.dart';
import '../../administrador/home/models/product_order.dart';
import '../../administrador/home/models/producto_api_model.dart';
import '../../administrador/home/service/plan_comercial_service.dart';
import '../../administrador/home/utils/calcular_planes_productos.dart';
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
final calculoTotalesProvider =
    FutureProvider.family<ProductOrder?, ProductoApiModel>(
        (ref, producto) async {
  final cantidad = ref.read(cantidadesProvider)[producto] ?? 1;
  final productosYPlanes = ref.watch(productosFiltradosNotifierProvider);

  // Verificamos si el estado está cargando o tiene error
  if (productosYPlanes.isLoading || productosYPlanes.hasError) {
    return null; // Puedes manejar esto mejor dependiendo de la UI
  }

  final List<PlanInfo> planInfos =
      productosYPlanes.value?.planInfoMap[producto.idProducto] ?? [];

  if (planInfos.isNotEmpty) {
    return calcularPlanesProductos(
        cantidad: cantidad, producto: producto, planInfos: planInfos);
  }

  return null; // Evita devolver un objeto vacío innecesario
});


// Detalles Pago
final detallesPagoProvider = FutureProvider<List<ProductOrder>>((ref) async {
  final productos = ref.watch(productosSeleccionadosProvider);
  final cantidades = ref.watch(cantidadesProvider);

  final productosYPlanes = ref.watch(productosFiltradosNotifierProvider);



  List<ProductOrder> detallesTotales = [];

  for (var producto in productos) {
    final cantidad = cantidades[producto] ?? 1;

  final List<PlanInfo> planInfos =
      productosYPlanes.value?.planInfoMap[producto.idProducto] ?? [];
    // Calcula los detalles usando el modelo DetallePagoModelo
    // final detalleProducto = await DetallePagoService.calcularTotales(ref, producto, cantidad);
    final detalleProducto = calcularPlanesProductos(
          cantidad: cantidad,
          planInfos: planInfos,
          producto: producto,
        );

    detallesTotales.add(detalleProducto);
  }

  return detallesTotales;
});

// TotalImpuestosSRI
final totalImpuestosProvider = StateProvider<List<TotalImpuestoModelo>>((ref) => []);
// 
final impuestosByProductoProvider = StateProvider<List<ImpuestoModelo>>((ref) => []);


// Provider detalle total

final totalPagoProvider = Provider<ProductOrder>((ref) {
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
    subtotal += double.parse(detalle.subtotal ?? '0.0');
    subtotalConIVA += double.parse(detalle.impuestos);
    total += double.parse(detalle.total);
  }

  return ProductOrder(
    bonificacionCaja: '0.0',
    
    cantidadCaja:   '0',
    codigo: '',
    costo: '0.0',
    desc:   '0.0',
    descVal: '0.0',
    div:    '0.0',
    impuestos: '0.0',
    precioCaja: '0.0',
    precioFinal: '0.0',
    producto: '',
    pvpr:   '0.0',
    utilidad: '0.0',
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

