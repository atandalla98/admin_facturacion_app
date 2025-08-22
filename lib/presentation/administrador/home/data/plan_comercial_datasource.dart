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


  // Future<bool> fetchAndSavePlanesComerciales() async {
  //   try {
  //     final token = await obtenerTokenGuardado();
  //     final empresaData = await obtenerEmpresaYAgencia();
  //     final empresaId = empresaData["empresaId"]!;
  //     final idAgencia = empresaData["idAgencia"]!;

  //     final url = Uri.http(
  //       '192.168.100.5', // IP del servidor
  //       '/cs-zero-sincroniza-back/public/api/plan/producto/agencia',
  //       {
  //         'idEmpresa': empresaId.toString(),
  //         'idAgencia': idAgencia.toString(),
  //         'origenSincroniza': 'APVM',
  //         'mostrarRegistros': '', // Opcional
  //         'page': '', // Opcional
  //       },
  //     );

  //     final response = await http.get(
  //       url,
  //       headers: {
  //         'Authorization': 'Bearer $token',
  //         'Accept': 'application/json'
  //       },
  //     );

  //   if (response.statusCode != 200) {
  //     print("❌ Error API: ${response.body}");
  //     return false;
  //   }
  //     // Convertimos la respuesta JSON en un objeto PlanesComercialesApiResponse
  //     final planesComercialesApiResponse =
  //         planesComercialesApiResponseFromJson(response.body);

  //     // Mapeamos los datos a PlanComercialModel
  //     final planComercial =
  //         mapApiResponseToPlanComercial(planesComercialesApiResponse);

  //     print(
  //         "📌 Plan comercial obtenido: ${planComercial.cabecerasPlanesComerciales.length} cabeceras, "
  //         "${planComercial.detallesPlanesComerciales.length} detalles.");

  //     if (planComercial.cabecerasPlanesComerciales.isEmpty &&
  //         planComercial.detallesPlanesComerciales.isEmpty) {
  //       print("⚠️ No hay planes comerciales válidos para guardar.");
  //       return false;
  //     }

  //     // 🔥 Generamos un UID y guardamos en Firestore
  //     final docRef = firestore.collection('planes_comerciales').doc();
  //     final planComercialWithUid = planComercial.copyWith(uid: docRef.id);

  //     await docRef.set(planComercialWithUid.toJson());

  //     print("✅ Plan comercial guardado exitosamente en Firestore.");
  //      return true;
  //   } catch (e) {
  //     print("❌ Error en `fetchAndSavePlanesComerciales`: $e");
  //     throw Exception('Error al obtener y guardar planes comerciales: $e');
  //   }
  // }

  
// Future<bool> fetchAndSavePlanesComerciales() async {
//   try {
//     final token = await obtenerTokenGuardado();
//     final url = Uri.http(
//       '192.168.100.5',
//       '/cs-zero-sincroniza-back/public/api/plan/producto/agencia',
//       {
//         'idEmpresa': '2',
//         'idAgencia': '37',
//         'origenSincroniza': 'APVM',
//         'mostrarRegistros': '',
//         'page': '',
//       },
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

//     final planesComercialesApiResponse =
//         planesComercialesApiResponseFromJson(response.body);
//     final planComercial =
//         mapApiResponseToPlanComercial(planesComercialesApiResponse);

//     if (planComercial.cabecerasPlanesComerciales.isEmpty &&
//         planComercial.detallesPlanesComerciales.isEmpty) {
//       print("⚠️ No hay planes comerciales válidos para guardar.");
//       return false;
//     }

//     print(
//         "📌 Plan comercial obtenido: ${planComercial.cabecerasPlanesComerciales.length} cabeceras, "
//         "${planComercial.detallesPlanesComerciales.length} detalles.");

//     final docRef = firestore.collection('planes_comerciales').doc('global_planes');
//     final docSnapshot = await docRef.get();

//     Map<String, dynamic> firestoreData = {};

//     if (docSnapshot.exists) {
//       firestoreData = docSnapshot.data() as Map<String, dynamic>;
//     } else {
//       firestoreData = {
//         "cabecerasPlanesComerciales": {},
//       };
//     }

//     // 🔹 Convertir las cabeceras actuales en un mapa para fácil acceso
//     Map<String, dynamic> cabecerasFirestore =
//         Map<String, dynamic>.from(firestoreData["cabecerasPlanesComerciales"] ?? {});

//     // 🔹 Actualizar o agregar cabeceras
//     for (var nuevaCabecera in planComercial.cabecerasPlanesComerciales) {
//       final idCabecera = nuevaCabecera.idCabeceraPlanComercial.toString();

//       if (cabecerasFirestore.containsKey(idCabecera)) {
//         // 🔄 Actualizar datos de la cabecera existente
//         cabecerasFirestore[idCabecera] = {
//           ...cabecerasFirestore[idCabecera],
//           ...nuevaCabecera.toJson(), // Mantiene datos anteriores y actualiza los nuevos
//         };
//         print("🔄 Cabecera actualizada en Firestore: $idCabecera");
//       } else {
//         // ✅ Agregar nueva cabecera
//         cabecerasFirestore[idCabecera] = nuevaCabecera.toJson();
//         cabecerasFirestore[idCabecera]["detallesPlanesComerciales"] = [];
//         print("✅ Nueva cabecera agregada en Firestore: $idCabecera");
//       }
//     }

//     // 🔹 Agregar o actualizar detalles en la cabecera correcta
//     for (var nuevoDetalle in planComercial.detallesPlanesComerciales) {
//       final idCabecera = nuevoDetalle.idCabeceraPlanComercial.toString();
//       final idDetalle = nuevoDetalle.idDetallePlanComercial.toString();

//       if (cabecerasFirestore.containsKey(idCabecera)) {
//         // Obtener la lista de detalles de la cabecera
//         List<dynamic> detalles =
//             List<dynamic>.from(cabecerasFirestore[idCabecera]["detallesPlanesComerciales"] ?? []);

//         // Buscar si el detalle ya existe
//         final index = detalles.indexWhere((d) => d["idDetallePlanComercial"] == idDetalle);

//         if (index != -1) {
//           detalles[index] = nuevoDetalle.toJson(); // 🔄 Actualizar detalle existente
//           print("🔄 Detalle actualizado en Firestore: $idDetalle");
//         } else {
//           detalles.add(nuevoDetalle.toJson()); // ✅ Agregar nuevo detalle
//           print("✅ Nuevo detalle agregado en Firestore: $idDetalle");
//         }

//         cabecerasFirestore[idCabecera]["detallesPlanesComerciales"] = detalles;
//       } else {
//         print("⚠️ Error: No se encontró la cabecera para el detalle $idDetalle");
//       }
//     }

//     // 🔥 Guardar en Firestore
//     await docRef.set({
//       "cabecerasPlanesComerciales": cabecerasFirestore,
//     });

//     print("🚀 Planes comerciales procesados y almacenados en Firestore.");

//     // 🔄 Construcción del body correcto para la API de replicación
//     final Map<String, List<Map<String, dynamic>>> agrupados = {};

//     for (var detalle in planComercial.detallesPlanesComerciales) {
//       final idCabecera = detalle.idCabeceraPlanComercial.toString();
//       final idProducto = detalle.idProducto;

//       agrupados.putIfAbsent(idCabecera, () => []);
//       agrupados[idCabecera]!.add({"idProducto": idProducto});
//     }

//     final List<Map<String, dynamic>> planesParaReplicar =
//         planComercial.cabecerasPlanesComerciales.map((cabecera) {
//       final idCabecera = cabecera.idCabeceraPlanComercial.toString();
//       return {
//         "idCabeceraPlanComercial": idCabecera,
//         "productos": agrupados[idCabecera] ?? [],
//       };
//     }).toList();

//     final replicadoUrl = Uri.parse(
//       'http://192.168.100.5/cs-zero-sincroniza-back/public/api/plan/comercial/producto/agencia/replicado',
//     );

//     final replicadoBody = jsonEncode({
//       "origenSincroniza": "APVM",
//       "idAgencia": '372',
//       "planesComerciales": planesParaReplicar,
//     });

//     // Descomentar para habilitar replicación en el backend
//     // final replicadoResponse = await http.post(
//     //   replicadoUrl,
//     //   headers: {
//     //     'Authorization': 'Bearer $token',
//     //     'Accept': 'application/json',
//     //     'Content-Type': 'application/json',
//     //   },
//     //   body: replicadoBody,
//     // );

//     // if (replicadoResponse.statusCode == 200) {
//     //   print("✅ Planes comerciales replicados en el backend.");
//     // } else {
//     //   print("❌ Error al replicar planes comerciales: ${replicadoResponse.body}");
//     // }

//     return true;
//   } catch (e) {
//     print("❌ Error en `fetchAndSavePlanesComerciales`: $e");
//     return false;
//   }
// }

// Future<bool> fetchAndSavePlanesComerciales() async {
//   try {
//     final token = await obtenerTokenGuardado();
//     // final empresaData = await obtenerEmpresaYAgencia();
//     final empresaId = '2';
//     final idAgencia = '37';

//     final url = Uri.http(
//       '192.168.100.5',
//       '/cs-zero-sincroniza-back/public/api/plan/producto/agencia',
//       {
//         'idEmpresa': empresaId.toString(),
//         'idAgencia': idAgencia.toString(),
//         'origenSincroniza': 'APVM',
//       },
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

//     // Convertimos la respuesta JSON en un objeto PlanesComercialesApiResponse
//     final planesComercialesApiResponse =
//         planesComercialesApiResponseFromJson(response.body);

//     // Mapeamos los datos a PlanComercialModel
//     final planComercial =
//         mapApiResponseToPlanComercial(planesComercialesApiResponse);

//     if (planComercial.cabecerasPlanesComerciales.isEmpty &&
//         planComercial.detallesPlanesComerciales.isEmpty) {
//       print("⚠️ No hay planes comerciales válidos para guardar.");
//       return false;
//     }

//     // Verificamos si ya existe en Firestore
//     final querySnapshot = await firestore
//         .collection('planes_comerciales')
//         .where("empresaId", isEqualTo: empresaId)
//         .where("idAgencia", isEqualTo: idAgencia)
//         .get();

//     if (querySnapshot.docs.isNotEmpty) {
//       final docRef = querySnapshot.docs.first.reference;
//       final existingData = PlanComercialModel.fromJson(querySnapshot.docs.first.data());

//       // Combinamos los datos existentes con los nuevos
//       final updatedPlanComercial = existingData.copyWith(
//         cabecerasPlanesComerciales: planComercial.cabecerasPlanesComerciales,
//         detallesPlanesComerciales: planComercial.detallesPlanesComerciales,
//       );

//       await docRef.set(updatedPlanComercial.toJson(), SetOptions(merge: true));
//       print("✅ Plan comercial actualizado en Firestore.");
//     } else {
//       // Si no existe, creamos un nuevo documento
//       final docRef = firestore.collection('planes_comerciales').doc();
//       final planComercialWithUid = planComercial.copyWith(uid: docRef.id);

//       await docRef.set(planComercialWithUid.toJson());
//       print("✅ Nuevo plan comercial guardado en Firestore.");
//     }

//     // Replicamos los planes comerciales en la API
//     final bool replicado = await replicarPlanesComerciales(planComercial, idAgencia, token);
//     if (!replicado) {
//       print("⚠️ No se pudo replicar el plan comercial.");
//     }

//     return true;
//   } catch (e) {
//     print("❌ Error en `fetchAndSavePlanesComerciales`: $e");
//     return false;
//   }
// }

/// Función para replicar los planes comerciales
// Future<bool> replicarPlanesComerciales(
//     PlanComercialModel planComercial, String idAgencia, String token) async {
//   try {
//     final url = Uri.http(
//       '192.168.100.5',
//       '/cs-zero-sincroniza-back/public/api/plan/comercial/producto/agencia/replicado',
//     );

//     final replicadoPayload = {
//       "origenSincroniza": "APVM",
//       "idAgencia": idAgencia,
//       "planesComerciales": planComercial.cabecerasPlanesComerciales.map((cabecera) {
//         return {
//           "idCabeceraPlanComercial": cabecera.idCabeceraPlanComercial,
//           "productos": planComercial.detallesPlanesComerciales
//               .where((detalle) => detalle.idCabeceraPlanComercial == cabecera.idCabeceraPlanComercial)
//               .map((detalle) => {"idProducto": detalle.idProducto})
//               .toList()
//         };
//       }).toList(),
//     };

//     // final response = await http.post(
//     //   url,
//     //   headers: {
//     //     'Authorization': 'Bearer $token',
//     //     'Accept': 'application/json',
//     //     'Content-Type': 'application/json',
//     //   },
//     //   body: jsonEncode(replicadoPayload),
//     // );

//     // if (response.statusCode == 200) {
//     //   print("✅ Plan comercial replicado exitosamente.");
//     //   return true;
//     // } else {
//     //   print("❌ Error al replicar planes comerciales: ${response.body}");
//     //   return false;
//     // }
//     print(replicadoPayload);
//     return false;
//   } catch (e) {
//     print("❌ Error en `replicarPlanesComerciales`: $e");
//     return false;
//   }
// }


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
