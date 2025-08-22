import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

import '../cache/empresa_shared_preferences.dart';
import '../models/producto_api_model.dart';

class ProductoApiDataSource {
  ProductoApiDataSource({required this.firestore});

  final FirebaseFirestore firestore;

  /// **Obtener el token desde SharedPreferences o API**
  Future<String> obtenerTokenGuardado() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token');

    if (token != null) {
      return token;
    } else {
      return await obtenerTokenYGuardar();
    }
  }

  /// **Solicitar un nuevo token y guardarlo en SharedPreferences**
  Future<String> obtenerTokenYGuardar() async {
    final response = await http.post(
      Uri.parse(
          'http://192.168.100.5/cs-zero-sincroniza-back/public/api/oauth/token'),
      body: {
        'grant_type': 'client_credentials',
        'client_id': '6',
        'client_secret': 'fZgkXHkuMAX9lhVDf2eEskxxeJRuiLBVSfNZJY0O',
      },
    );

    if (response.statusCode == 200) {
      final responseData = json.decode(response.body);
      final token = responseData['access_token'];

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('access_token', token);

      return token;
    } else {
      throw Exception("Error al obtener el token de autenticación.");
    }
  }

  /// **Obtener `empresaId` e `idAgencia` desde SharedPreferences**
  Future<Map<String, String>> obtenerEmpresaYAgencia() async {
    final empresa = await EmpresaSharedPreferences.loadEmpresa();

    if (empresa == null) {
      throw Exception("No se encontró información de la empresa en caché.");
    }

    return {
      "empresaId": empresa.idEmpresa,
      "idAgencia": empresa.idAgencia,
    };
  }

  /// **Función para obtener productos de la API y guardarlos en Firestore**

  // Future<bool> fetchAndSaveProductos() async {
  //   try {
  //     final token = await obtenerTokenGuardado();
  //     const empresaId = '2';
  //     const idAgencia = '37';

  //     final url = Uri.parse(
  //       'http://192.168.100.5/cs-zero-sincroniza-back/public/api/empresa/$empresaId/agencia/$idAgencia/productos',
  //     );

  //     final response = await http.get(
  //       url,
  //       headers: {
  //         'Authorization': 'Bearer $token',
  //         'Accept': 'application/json',
  //       },
  //     );

  //     if (response.statusCode != 200) {
  //       print("❌ Error API: ${response.body}");
  //       return false;
  //     }

  //     final productosApiResponse = productosApiResponseFromJson(response.body);
  //     final List<ProductoApiModel> productos = productosApiResponse.data
  //         .map((datum) => ProductoMapper.fromDatum(datum))
  //         .toList();

  //     print("📌 Productos obtenidos: ${productos.length}");

  //     if (productos.isEmpty) {
  //       print("⚠️ No hay productos válidos para guardar.");
  //       return false;
  //     }

  //     final batch = firestore.batch();
  //     final List<Map<String, dynamic>> productosParaReplicar = [];

  //     for (var producto in productos) {
  //       final docRef =
  //           firestore.collection('productos').doc(producto.idProducto.toString());
  //       final docSnapshot = await docRef.get();

  //       if (docSnapshot.exists) {
  //         final existingData = docSnapshot.data() as Map<String, dynamic>;
  //         final newData = producto.toJson();

  //         // 🔹 Obtener solo los valores que han cambiado
  //         final Map<String, dynamic> updatedFields =
  //             _obtenerCamposModificados(existingData, newData);

  //         if (updatedFields.isNotEmpty) {
  //           batch.set(docRef, updatedFields, SetOptions(merge: true));
  //           productosParaReplicar.add({"idProducto": producto.idProducto});
  //           // print("🔄 Producto actualizado en Firestore: ${producto.idProducto}");
  //         } else {
  //           // print("✅ Producto sin cambios: ${producto.idProducto}");
  //         }
  //       } else {
  //         // 🔹 Si no existe, se crea el producto completo
  //         batch.set(docRef, producto.toJson());
  //         productosParaReplicar.add({"idProducto": producto.idProducto});
  //         // print("✅ Nuevo producto agregado en Firestore: ${producto.idProducto}");
  //       }
  //     }

  //     await batch.commit();
  //     print(
  //         "🚀 ${productosParaReplicar.length} productos actualizados o agregados en Firestore.");

  //     if (productosParaReplicar.isNotEmpty) {
  //       // 🔄 Notificar al backend solo los productos realmente modificados
  //       final replicadoUrl = Uri.parse(
  //         'http://192.168.100.5/cs-zero-sincroniza-back/public/api/producto/empresa/replicado',
  //       );

  //       final replicadoBody = jsonEncode({
  //         "rucEmpresa": empresaId,
  //         "establecimientoAgencia": idAgencia,
  //         "informacion": productosParaReplicar,
  //       });

  //       // final replicadoResponse = await http.post(
  //       //   replicadoUrl,
  //       //   headers: {
  //       //     'Authorization': 'Bearer $token',
  //       //     'Accept': 'application/json',
  //       //     'Content-Type': 'application/json',
  //       //   },
  //       //   body: replicadoBody,
  //       // );

  //       // if (replicadoResponse.statusCode == 200) {
  //       //   print("✅ Productos replicados en el backend.");
  //       // } else {
  //       //   print("❌ Error al replicar productos: ${replicadoResponse.body}");
  //       //   return false;
  //       // }
  //     }

  //     return true;
  //   } catch (e) {
  //     print("❌ Error en fetchAndSaveProductos: $e");
  //     return false;
  //   }
  // }

  /// **Función para obtener solo los campos modificados entre dos documentos**
  Map<String, dynamic> _obtenerCamposModificados(
      Map<String, dynamic> oldData, Map<String, dynamic> newData) {
    Map<String, dynamic> modifiedFields = {};

    newData.forEach((key, newValue) {
      if (!oldData.containsKey(key) || oldData[key] != newValue) {
        modifiedFields[key] = newValue;
      }
    });

    return modifiedFields;
  }

  /// **Función para obtener productos desde Firestore**

Future<List<ProductoApiModel>> getProductosFromRealtimeDB() async {
  try {
    const idAgencia = '37';
    final databaseRef = FirebaseDatabase.instance.ref("productos");
    final snapshot = await databaseRef.get();

    if (!snapshot.exists || snapshot.value == null) {
      print("⚠️ No se encontraron productos en Realtime Database.");
      return [];
    }

    // ✅ Paso 1: Convertimos snapshot.value en un Map<String, dynamic>
    final Map<String, dynamic> productosData =
        Map<String, dynamic>.from(snapshot.value as Map);

    if (!productosData.containsKey("agencia$idAgencia")) {
      print("⚠️ No hay datos para agencia$idAgencia");
      return [];
    }

    // ✅ Paso 2: Detectamos si los productos están en una lista o un mapa
    final dynamic productosRaw = productosData["agencia$idAgencia"];

    List<dynamic> productosListRaw = [];

    if (productosRaw is List) {
      productosListRaw = productosRaw;
    } else if (productosRaw is Map) {
      productosListRaw = productosRaw.values.toList();
    } else {
      print("⚠️ Formato inesperado para agencia$idAgencia en productos.");
      return [];
    }

    print("📌 Productos encontrados en Realtime Database: ${productosListRaw.length}");

    // ✅ Paso 3: Convertimos la lista en objetos ProductoApiModel
    final List<ProductoApiModel> productosList = productosListRaw
        .where((producto) => producto != null) // 🔹 Filtramos valores nulos
        .map((producto) {
          try {
            final Map<String, dynamic> productoData =
                Map<String, dynamic>.from(producto as Map);
            return ProductoApiModel.fromJson(productoData);
          } catch (e) {
            print("⚠️ Error al procesar producto → $e");
            return null;
          }
        })
        .whereType<ProductoApiModel>() // 🔹 Filtramos objetos nulos
        .toList();

    return productosList;
  } catch (e) {
    print("❌ Error al obtener productos desde Realtime Database: $e");
    throw Exception('Error al obtener productos desde Realtime Database: $e');
  }
}

  /// **🔍 Buscar un producto por código en Firestore**
  Future<Map<String, dynamic>?> getProductoByCodigo(
      String codigoProducto, String empresaId, String sucursalId) async {
    try {
      // 🔹 Consultar Firestore con filtros
      final querySnapshot = await firestore
          .collection('productos')
          .where('empresaId', isEqualTo: empresaId) // 📌 Filtrar por empresa
          .where('agenciaId', isEqualTo: sucursalId) // 📌 Filtrar por agencia
          .where('codigo_franquicia',
              isEqualTo: codigoProducto) // 📌 Filtrar por código
          .limit(1) // 📌 Solo un resultado
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        final doc = querySnapshot.docs.first; // 📌 Obtener el primer resultado
        return {
          'idProducto': doc.id,
          ...doc.data()
        }; // 📌 Retornar con el ID del producto
      }
      return null; // 📌 No encontrado
    } catch (e) {
      throw Exception('Error al buscar producto en Firestore: $e');
    }
  }

  /// 🔥 Función que escucha en tiempo real los productos de Firestore
  // Stream<List<ProductoApiModel>> productosStream() {
  //   return firestore.collection('productos').snapshots().map((snapshot) {
  //     return snapshot.docs
  //         .map((doc) {
  //           try {
  //             final data = doc.data();
  //             return ProductoApiModel.fromJson({
  //               ...data,
  //               'uid': doc.id, // Agregamos el ID del documento como `uid`
  //             });
  //           } catch (e) {
  //             print("⚠️ Error al convertir producto Firestore: $e");
  //             return null;
  //           }
  //         })
  //         .whereType<ProductoApiModel>()
  //         .toList();
  //   });
  // }
Stream<List<ProductoApiModel>> productosStream() {
  const String idAgencia = '37'; // Filtrar por agencia específica
  DatabaseReference productosRef = FirebaseDatabase.instance.ref('productos');

  return productosRef.onValue.map((event) {
    final data = event.snapshot.value as Map<dynamic, dynamic>?;

    if (data == null) return [];

    List<ProductoApiModel> productos = [];

    // Verificamos si la agencia existe en los datos
    if (!data.containsKey("agencia$idAgencia")) {
      print("⚠️ No hay datos para agencia$idAgencia en productos.");
      return [];
    }

    final productosAgencia = data["agencia$idAgencia"];

    if (productosAgencia is Map<dynamic, dynamic>) {
      // ✅ Caso cuando `productosAgencia` es un Map
      productosAgencia.forEach((idProducto, productoData) {
        try {
          final productoMap = Map<String, dynamic>.from(productoData);
          productos.add(ProductoApiModel.fromJson({
            ...productoMap,
            'uid': idProducto, // Agregamos el ID del producto como `uid`
          }));
        } catch (e) {
          print("⚠️ Error al convertir producto de Realtime Database: $e");
        }
      });
    } else if (productosAgencia is List<dynamic>) {
      // ✅ Caso cuando `productosAgencia` es una Lista
      for (var productoData in productosAgencia) {
        try {
          if (productoData is Map<dynamic, dynamic>) {
            final productoMap = Map<String, dynamic>.from(productoData);
            productos.add(ProductoApiModel.fromJson(productoMap));
          } else {
            print("⚠️ Producto ignorado, no es un mapa válido: $productoData");
          }
        } catch (e) {
          print("⚠️ Error al procesar producto en lista: $e");
        }
      }
    } else {
      print("⚠️ Formato inesperado para agencia$idAgencia: ${productosAgencia.runtimeType}");
    }

    return productos;
  });
}

}

final productoApiDataSourceProvider = Provider(
  (ref) => ProductoApiDataSource(
    firestore: FirebaseFirestore.instance
      ..settings = const Settings(persistenceEnabled: true),
  ),
);
