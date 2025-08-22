// import 'dart:convert';

// import 'package:firebase_database/firebase_database.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// import '../models/producto_api_model.dart';
// import 'get_token.dart';
// import 'package:http/http.dart' as http;

// /// **Servicio para obtener productos desde Firebase Realtime Database**
// class ProductosService {
//   final DatabaseReference _db = FirebaseDatabase.instance.ref();

//   /// **Obtener productos desde Firebase con manejo seguro de `null`**
//   Future<List<ProductoApiModel>> obtenerProductos(String empresaId, String idAgencia) async {
//     try {
//       final snapshot = await _db
//           .child('productos')
//           .child("empresa_$empresaId")
//           .child("agencia_$idAgencia")
//           .get();

//       if (!snapshot.exists || snapshot.value == null) {
//         return []; // 📌 Si no hay datos, retornar lista vacía
//       }

//       final dynamic rawData = snapshot.value;

//       if (rawData is Map<dynamic, dynamic>) {
//         // ✅ Filtramos valores `null` y convertimos a `ProductoInfoApi`
//         return rawData.entries
//             .where((entry) => entry.value != null)
//             .map((entry) => ProductoApiModel.fromJson(Map<String, dynamic>.from(entry.value)))
//             .toList();
//       } else if (rawData is List<dynamic>) {
//         // ✅ Filtramos valores `null` y convertimos a `ProductoInfoApi`
//         return rawData
//             .where((item) => item != null && item is Map)
//             .map((item) => ProductoApiModel.fromJson(Map<String, dynamic>.from(item)))
//             .toList();
//       } else {
//         throw Exception("❌ Formato inesperado en Firebase: ${rawData.runtimeType}");
//       }
//     } catch (e) {
//       throw Exception("❌ Error al obtener productos: $e");
//     }
//   }

//   /// **Guardar productos en Firebase Realtime Database con estructura optimizada**
//   Future<List<ProductoApiModel>> guardarProductos(
//       String empresaId, String idAgencia) async {
//     final DatabaseReference realtimeDb = FirebaseDatabase.instance.ref();

//     // **Obtener datos de la API**
//     final List<ProductoApiModel> productos =
//         await obtenerDatosProductos(empresaId, idAgencia);

//     if (productos.isEmpty) throw Exception("No se encontraron productos.");

//     // **Guardar los productos bajo empresaId y idAgencia con `id_producto` como clave**
//     final Map<String, dynamic> productosMap = {
//       for (var producto in productos) producto.idProducto: producto.toJson()
//     };

//     await realtimeDb
//         .child('productos')
//         .child(
//             "empresa_$empresaId") // 🔹 Prefijo "empresa_" para mayor claridad
//         .child(
//             "agencia_$idAgencia") // 🔹 Prefijo "agencia_" para evitar solo números
//         .set(productosMap);

//     return productos;
//   }

  
//   /// **🔍 Buscar un producto por código en Firebase**
//   Future<Map<String, dynamic>?> getProductoByCodigo(
//       String codigoProducto, String empresaId, String sucursalId) async {
//     final snapshot = await _db
//         .child('productos')
//         .child('empresa_$empresaId') // 📌 Estructura limpia
//         .child('agencia_$sucursalId')
//         .orderByChild('codigo_franquicia')
//         .equalTo(codigoProducto)
//         .limitToFirst(1)
//         .get();

//     if (snapshot.exists && snapshot.value != null) {
//       final data = Map<String, dynamic>.from(snapshot.value as Map);
//       final productoKey = data.keys.first; // 📌 Obtener clave única
//       return Map<String, dynamic>.from(data[productoKey]); // 📌 Extraer info
//     }
//     return null;
//   }
// }

// /// **Provider del servicio**
// final productosServiceProvider = Provider<ProductosService>((ref) {
//   return ProductosService();
// });

// Future<List<ProductoApiModel>> obtenerDatosProductos(
//     String empresaId, String idAgencia) async {
//   try {
//     final token = await obtenerTokenGuardado();

//     final url = Uri.parse(
//       'http://192.168.100.5/cs-zero-sincroniza-back/public/api/empresa/$empresaId/agencia/$idAgencia/productos',
//     );

//     final response = await http.get(
//       url,
//       headers: {
//         'Authorization': 'Bearer $token',
//       },
//     );

//     if (response.statusCode == 200) {
//       final dynamic responseData = json.decode(response.body);

//       if (responseData['data'] is List) {
//         return (responseData['data'] as List)
//             .map((item) => ProductoApiModel.fromJson(item))
//             .toList();
//       } else {
//         throw Exception("El formato de los datos no es válido.");
//       }
//     } else {
//       throw Exception("Error al obtener datos de la empresa desde la API.");
//     }
//   } catch (e) {
//     throw Exception("Error al procesar las APIs: $e");
//   }
// }
