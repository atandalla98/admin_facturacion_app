import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/plan_comercial_api_model.dart';
import '../models/producto_api_model.dart';


final planComercialProductoServiceProvider = Provider((ref) {
  return PlanComercialProductoService(firestore: FirebaseFirestore.instance);
});

final productosFiltradosNotifierProvider =
    StateNotifierProvider<ProductosFiltradosNotifier, AsyncValue<ProductosYPlanes>>((ref) {
  final service = ref.read(planComercialProductoServiceProvider);
  return ProductosFiltradosNotifier(service);
});

class ProductosFiltradosNotifier extends StateNotifier<AsyncValue<ProductosYPlanes>> {
  final PlanComercialProductoService _service;

  ProductosFiltradosNotifier(this._service) : super(const AsyncValue.loading()) {
    loadProductosFiltrados();
  }

  Future<void> loadProductosFiltrados() async {
    try {
      final productosYPlanes = await _service.getFilteredProductos();
      state = AsyncValue.data(productosYPlanes);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }
}


class PlanComercialProductoService {
  final FirebaseFirestore firestore;

  PlanComercialProductoService({required this.firestore});

  Future<ProductosYPlanes> getFilteredProductos() async {
    try {
      // Recuperar TODOS los productos
      final productosSnapshot = await firestore.collection('productos').get();
      final List<ProductoApiModel> productos = productosSnapshot.docs
          .map((doc) => ProductoApiModel.fromJson({...doc.data(), 'uid': doc.id}))
          .toList();

      // Recuperar TODOS los planes comerciales
      final planesSnapshot = await firestore.collection('planes_comerciales').get();
      final List<PlanComercialModel> planesComerciales = planesSnapshot.docs
          .map((doc) => PlanComercialModel.fromJson({...doc.data(), 'uid': doc.id}))
          .toList();

      // Precomputar un mapa que asocie el ID del producto a su información de planes.
      final Map<String, List<PlanInfo>> planInfoMap = {};

      for (final plan in planesComerciales) {
        // Construir un mapa: id_cabecera -> CabecerasPlanesComercialesModel
        final Map<int, CabecerasPlanesComercialesModel> cabeceraMap = {
          for (var cab in plan.cabecerasPlanesComerciales) cab.idCabeceraPlanComercial: cab,
        };

        // Para cada detalle del plan, agregar la información en el map
        for (final detalle in plan.detallesPlanesComerciales) {
          final String productId = detalle.idProducto.toString();
          final cabecera = cabeceraMap[detalle.idCabeceraPlanComercial];
          if (cabecera != null) {
            final planInfo = PlanInfo(
              cabeceraNombre: cabecera.nombre,
              promociones: detalle.promocionProducto,
            );
            planInfoMap.putIfAbsent(productId, () => []).add(planInfo);
          }
        }
      }

      // Retornar TODOS los productos y el mapa de información de planes
      return ProductosYPlanes(
        productos: productos,
        planes: planesComerciales,
        planInfoMap: planInfoMap,
      );
    } catch (e) {
      print("❌ Error al obtener productos: $e");
      throw Exception("Error al obtener productos: $e");
    }
  }
}


class ProductosYPlanes {
  final List<ProductoApiModel> productos;
  final List<PlanComercialModel> planes;
  final Map<String, List<PlanInfo>> planInfoMap;

  ProductosYPlanes({
    required this.productos,
    required this.planes,
    required this.planInfoMap,
  });
}

class PlanInfo {
  final String cabeceraNombre;
  final List<PromocionProductoModel> promociones;

  PlanInfo({
    required this.cabeceraNombre,
    required this.promociones,
  });
}
