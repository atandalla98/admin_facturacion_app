import 'dart:convert';

import 'package:firebase_database/firebase_database.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/plan_comercial_api_model.dart';
import '../models/producto_api_model.dart';

final planComercialProductoServiceProvider = Provider((ref) {
  return PlanComercialProductoService(database: FirebaseDatabase.instance);
});

final productosFiltradosNotifierProvider = StateNotifierProvider<
    ProductosFiltradosNotifier, AsyncValue<ProductosYPlanes>>((ref) {
  final service = ref.read(planComercialProductoServiceProvider);
  return ProductosFiltradosNotifier(service);
});

class ProductosFiltradosNotifier
    extends StateNotifier<AsyncValue<ProductosYPlanes>> {
  final PlanComercialProductoService _service;

  ProductosFiltradosNotifier(this._service)
      : super(const AsyncValue.loading()) {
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
  final FirebaseDatabase database;

  PlanComercialProductoService({required this.database});
  Future<ProductosYPlanes> getFilteredProductos() async {
    try {
      const String idAgencia = '37'; // Define la agencia específica
      final database = FirebaseDatabase.instance;

      // Obtener productos y planes comerciales
      final productosSnapshot = await database.ref('productos').get();
      final planesSnapshot = await database.ref('planesComerciales').get();

      if (!productosSnapshot.exists || !planesSnapshot.exists) {
        throw Exception("No hay datos disponibles en la base de datos.");
      }

      // 🔹 Convertimos los datos de Firebase correctamente
      final productosData =
          (productosSnapshot.value as Map).cast<String, dynamic>();
      final planesData = (planesSnapshot.value as Map).cast<String, dynamic>();

      // Acceder solo a los datos de la agencia específica
      if (!productosData.containsKey("agencia$idAgencia")) {
        throw Exception("No hay datos para agencia$idAgencia en productos.");
      }
      if (!planesData.containsKey("agencia$idAgencia")) {
        throw Exception(
            "No hay datos para agencia$idAgencia en planes comerciales.");
      }

      // final productosAgencia = (productosData["agencia$idAgencia"] as Map).cast<String, dynamic>();
      final productosAgencia =
          productosData["agencia$idAgencia"] as List<dynamic>? ?? [];

      final planesAgencia =
          (planesData["agencia$idAgencia"] as Map).cast<String, dynamic>();

      List<ProductoApiModel> productos = [];
      List<PlanComercialModel> planesComerciales = [];
      Map<String, List<PlanInfo>> planInfoMap = {};

      // ✅ Procesar los productos asegurando la conversión correcta
      for (var productoData in productosAgencia) {
        try {
          final productoMap = Map<String, dynamic>.from(productoData);
          productos.add(ProductoApiModel.fromJson(productoMap));
        } catch (e) {
          print("⚠️ Error al procesar producto → $e");
        }
      }

      // ✅ Procesar los planes comerciales asegurando la conversión correcta
      planesAgencia.forEach((cabeceraId, cabeceraData) {
        try {
          final planData = Map<String, dynamic>.from(cabeceraData as Map);

          // ✅ Verificar si el plan está inactivo antes de continuar
          if (planData['estadoPlanComercial'] == 'I') {
            print("⚠️ Plan comercial ignorado (estado inactivo): $cabeceraId");
            return; // Evita seguir procesando este plan
          }
          
          dynamic productosData = planData['productos']; // Obtenemos el dato

          Map<String, dynamic> productosMap = {}; // Inicializamos un mapa vacío

          // Verificamos el tipo de productosData
          if (productosData is Map) {
            productosMap = Map<String, dynamic>.from(productosData);
          } else if (productosData is List) {
            // Si es una lista, la convertimos en un Map numerado
            for (int i = 0; i < productosData.length; i++) {
              if (productosData[i] is Map) {
                productosMap[i.toString()] =
                    Map<String, dynamic>.from(productosData[i]);
              }
            }
          }

          final List<dynamic> productosEnPlan = productosMap.values.toList();

          Map<String, PlanProductoModel> productosDelPlan = {};

          if (productosEnPlan != null) {
            for (int i = 0; i < productosEnPlan.length; i++) {
              try {
                final productoMap =
                    Map<String, dynamic>.from(productosEnPlan[i]);

                // Creamos un ID para cada producto basado en su índice
                final String productoId = i.toString();

                // ✅ Verificar y convertir correctamente la lista de promociones
                final String? promocionRawString =
                    productoMap['promocionProducto'] as String?;
                List<PromocionProductoModel> promociones = [];

                if (promocionRawString != null &&
                    promocionRawString.isNotEmpty) {
                  final List<dynamic> promocionList =
                      jsonDecode(promocionRawString);
                  promociones = promocionList
                      .map((promo) => PromocionProductoModel.fromJson(
                          Map<String, dynamic>.from(promo)))
                      .toList();
                }

                productosDelPlan[productoId] = PlanProductoModel(
                  idProducto: int.tryParse(productoId) ?? 0,
                  promocionProducto: promociones,
                );

                final planInfo = PlanInfo(
                  cabeceraNombre: planData['nombre'] ?? 'Sin nombre',
                  promociones: promociones,
                  fechaFin: planData['fechaFin'] ?? '',
                  fechaInicio: planData['fechaInicio'] ?? '',
                );

                planInfoMap.putIfAbsent(productoId, () => []).add(planInfo);
              } catch (e) {
                print("⚠️ Error al procesar producto en plan: $e");
              }
            }
          }

          planesComerciales.add(PlanComercialModel(
            uid: cabeceraId,
            nombre: planData['nombre'] ?? 'Sin nombre',
            descripcion: planData['descripcion'] ?? 'Sin descripción',
            tipoPlanComercial: planData['tipoPlanComercial'] ?? '',
            idCabeceraPlanComercial: int.tryParse(cabeceraId) ?? 0,
            idEmpresa: int.tryParse(planData['idEmpresa'].toString()) ?? 0,
            fechaInicio: planData['fechaInicio'],
            fechaFin: planData['fechaFin'],
            estadoPlanComercial: planData['estadoPlanComercial'] ?? '',
            productos: productosDelPlan,
          ));
        } catch (e) {
          print("⚠️ Error al procesar plan comercial UID: $cabeceraId → $e");
        }
      });

      return ProductosYPlanes(
        productos: productos,
        planes: planesComerciales,
        planInfoMap: planInfoMap,
      );
    } catch (e) {
      print("❌ Error al obtener productos desde Realtime Database: $e");
      throw Exception("Error al obtener productos desde Realtime Database: $e");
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
  final String fechaInicio;
  final String fechaFin;

  PlanInfo({
    required this.cabeceraNombre,
    required this.promociones,
    required this.fechaInicio,
    required this.fechaFin,
  });
}


  // Future<ProductosYPlanes> getFilteredProductos() async {
  //   try {
  //     final productosSnapshot = await database.ref('productos').get();
  //     final planesSnapshot = await database.ref('planes_comerciales').get();

  //     if (!productosSnapshot.exists || !planesSnapshot.exists) {
  //       throw Exception("No hay datos disponibles en la base de datos.");
  //     }

  //     final Map<String, dynamic> productosData = Map<String, dynamic>.from(productosSnapshot.value as Map);
  //     final Map<String, dynamic> planesData = Map<String, dynamic>.from(planesSnapshot.value as Map);

  //     List<ProductoApiModel> productos = [];
  //     List<PlanComercialModel> planesComerciales = [];
  //     Map<String, List<PlanInfo>> planInfoMap = {};

  //     // Procesar los productos
  //     productosData.forEach((agenciaId, productosPorAgencia) {
  //       (productosPorAgencia as Map<String, dynamic>).forEach((productoId, data) {
  //         productos.add(ProductoApiModel.fromJson({...data, 'uid': productoId}));
  //       });
  //     });

  //     // Procesar los planes comerciales
  //     planesData.forEach((agenciaId, cabeceras) {
  //       (cabeceras as Map<String, dynamic>).forEach((cabeceraId, cabeceraData) {
  //         final cabeceraNombre = cabeceraData['nombre'] ?? 'Sin nombre';
  //         final productosEnPlan = cabeceraData['productos'] as Map<String, dynamic>?;
          
  //         if (productosEnPlan != null) {
  //           productosEnPlan.forEach((productoId, productoData) {
  //             final promociones = (productoData['promocionProducto'] as List<dynamic>?)?.map((promo) {
  //               return PromocionProductoModel.fromJson(promo);
  //             }).toList() ?? [];
              
  //             final planInfo = PlanInfo(
  //               cabeceraNombre: cabeceraNombre,
  //               promociones: promociones,
  //             );
              
  //             planInfoMap.putIfAbsent(productoId, () => []).add(planInfo);
  //           });
  //         }
          
  //         planesComerciales.add(PlanComercialModel.fromJson({...cabeceraData, 'uid': cabeceraId}));
  //       });
  //     });

  //     return ProductosYPlanes(
  //       productos: productos,
  //       planes: planesComerciales,
  //       planInfoMap: planInfoMap,
  //     );
  //   } catch (e) {
  //     print("❌ Error al obtener productos desde Realtime Database: $e");
  //     throw Exception("Error al obtener productos desde Realtime Database: $e");
  //   }
  // }


