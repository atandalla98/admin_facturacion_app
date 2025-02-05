import 'package:admin_facturacion_app/presentation/administrador/home/models/plan_comercial_api_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../cache/empresa_shared_preferences.dart';
import '../mapper/plan_comercial_mapper.dart';
import '../models/plan_comercial_api_response.dart';

class PlanComercialApiDataSource {
  PlanComercialApiDataSource({required this.firestore});

  final FirebaseFirestore firestore;

  /// **Función para obtener productos de la API y guardarlos en Firestore**


  Future<bool> fetchAndSavePlanesComerciales() async {
    try {
      final token = await obtenerTokenGuardado();
      final empresaData = await obtenerEmpresaYAgencia();
      final empresaId = empresaData["empresaId"]!;
      final idAgencia = empresaData["idAgencia"]!;

      final url = Uri.http(
        '192.168.100.5', // IP del servidor
        '/cs-zero-sincroniza-back/public/api/plan/producto/agencia',
        {
          'idEmpresa': empresaId.toString(),
          'idAgencia': idAgencia.toString(),
          'origenSincroniza': 'APVM',
          'mostrarRegistros': '', // Opcional
          'page': '', // Opcional
        },
      );

      final response = await http.get(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json'
        },
      );

    if (response.statusCode != 200) {
      print("❌ Error API: ${response.body}");
      return false;
    }
      // Convertimos la respuesta JSON en un objeto PlanesComercialesApiResponse
      final planesComercialesApiResponse =
          planesComercialesApiResponseFromJson(response.body);

      // Mapeamos los datos a PlanComercialModel
      final planComercial =
          mapApiResponseToPlanComercial(planesComercialesApiResponse);

      print(
          "📌 Plan comercial obtenido: ${planComercial.cabecerasPlanesComerciales.length} cabeceras, "
          "${planComercial.detallesPlanesComerciales.length} detalles.");

      if (planComercial.cabecerasPlanesComerciales.isEmpty &&
          planComercial.detallesPlanesComerciales.isEmpty) {
        print("⚠️ No hay planes comerciales válidos para guardar.");
        return false;
      }

      // 🔥 Generamos un UID y guardamos en Firestore
      final docRef = firestore.collection('planes_comerciales').doc();
      final planComercialWithUid = planComercial.copyWith(uid: docRef.id);

      await docRef.set(planComercialWithUid.toJson());

      print("✅ Plan comercial guardado exitosamente en Firestore.");
       return true;
    } catch (e) {
      print("❌ Error en `fetchAndSavePlanesComerciales`: $e");
      
      return false;
    }
  }


  /// **Función para obtener planes comerciales desde Firestore**
  Future<List<PlanComercialModel>> getPlanesComercialesFromFirestore() async {
    try {
      final snapshot = await firestore.collection('planes_comerciales').get();

      if (snapshot.docs.isEmpty) {
        print("⚠️ No se encontraron planes comerciales en Firestore.");
        return [];
      }

      print("📌 Planes Comerciales encontrados en Firestore: ${snapshot.docs.length}");

      return snapshot.docs
          .map((doc) {
            try {
              final data = doc.data();
              print("🔹 Documento obtenido: ${data}");
              return PlanComercialModel.fromJson({
                ...data,
                'uid': doc.id, // Agregamos el ID del documento como `uid`
              });
            } catch (e) {
              print("⚠️ Error al convertir plan comercial Firestore: $e");
              return null; // Evita que la función falle por un solo error
            }
          })
          .whereType<PlanComercialModel>()
          .toList(); // Filtra productos nulos
    } catch (e) {
      print("❌ Error al obtener productos desde Firestore: $e");
      throw Exception('Error al obtener productos desde Firestore: $e');
    }
  }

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
}

final planesComercialesApiDataSourceProvider = Provider(
  (ref) => PlanComercialApiDataSource(
    firestore: FirebaseFirestore.instance
      ..settings = const Settings(persistenceEnabled: true),
  ),
);
