import 'package:admin_facturacion_app/presentation/administrador/home/models/producto_api_model.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

import '../cache/empresa_shared_preferences.dart';
import '../mapper/producto_mapper.dart';
import '../models/producto_api_response.dart';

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

Future<bool> fetchAndSaveProductos() async {
  try {
    final token = await obtenerTokenGuardado();
    final empresaData = await obtenerEmpresaYAgencia();
    final empresaId = empresaData["empresaId"]!;
    final idAgencia = empresaData["idAgencia"]!;

    final url = Uri.parse(
      'http://192.168.100.5/cs-zero-sincroniza-back/public/api/empresa/$empresaId/agencia/$idAgencia/productos',
    );

    final response = await http.get(
      url,
      headers: {
        'Authorization': 'Bearer $token',
        'Accept': 'application/json',
      },
    );

    if (response.statusCode != 200) {
      print("❌ Error API: ${response.body}");
      return false;
    }

    // Convertimos la respuesta JSON en un objeto ProductosApiResponse
    final productosApiResponse = productosApiResponseFromJson(response.body);

    // Mapeamos los datos a ProductoApiModel
    final List<ProductoApiModel> productos = productosApiResponse.data
        .map((datum) => ProductoMapper.fromDatum(datum))
        .toList();

    print("📌 Productos obtenidos: ${productos.length}");

    if (productos.isEmpty) {
      print("⚠️ No hay productos válidos para guardar.");
      return false;
    }

    // Guardamos en Firestore usando batch
    final batch = firestore.batch();
    for (var producto in productos) {
      final docRef = firestore.collection('productos').doc(producto.idProducto);
      batch.set(docRef, producto.toJson());
    }
    await batch.commit();

    print("✅ ${productos.length} productos guardados exitosamente en Firestore.");
    return true;
  } catch (e) {
    print("❌ Error en fetchAndSaveProductos: $e");
    return false;
  }
}


  /// **Función para obtener productos desde Firestore**
  Future<List<ProductoApiModel>> getProductosFromFirestore() async {
    try {
      final snapshot = await firestore.collection('productos').get();

      if (snapshot.docs.isEmpty) {
        print("⚠️ No se encontraron productos en Firestore.");
        return [];
      }

      print("📌 Productos encontrados en Firestore: ${snapshot.docs.length}");

      return snapshot.docs
          .map((doc) {
            try {
              final data = doc.data();
              print("🔹 Documento obtenido: ${data}");
              return ProductoApiModel.fromJson({
                ...data,
                'uid': doc.id, // Agregamos el ID del documento como `uid`
              });
            } catch (e) {
              print("⚠️ Error al convertir producto Firestore: $e");
              return null; // Evita que la función falle por un solo error
            }
          })
          .whereType<ProductoApiModel>()
          .toList(); // Filtra productos nulos
    } catch (e) {
      print("❌ Error al obtener productos desde Firestore: $e");
      throw Exception('Error al obtener productos desde Firestore: $e');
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
  Stream<List<ProductoApiModel>> productosStream() {
    return firestore.collection('productos').snapshots().map((snapshot) {
      return snapshot.docs
          .map((doc) {
            try {
              final data = doc.data();
              return ProductoApiModel.fromJson({
                ...data,
                'uid': doc.id, // Agregamos el ID del documento como `uid`
              });
            } catch (e) {
              print("⚠️ Error al convertir producto Firestore: $e");
              return null;
            }
          })
          .whereType<ProductoApiModel>()
          .toList();
    });
  }
}

final productoApiDataSourceProvider = Provider(
  (ref) => ProductoApiDataSource(
    firestore: FirebaseFirestore.instance
      ..settings = const Settings(persistenceEnabled: true),
  ),
);
