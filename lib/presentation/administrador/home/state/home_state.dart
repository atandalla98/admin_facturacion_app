import 'dart:convert';
import 'dart:io';
import 'package:admin_facturacion_app/presentation/administrador/home/models/empresa_info_api.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';

import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../domain/domain.dart';

import 'package:device_info_plus/device_info_plus.dart';

import '../cache/empresa_shared_preferences.dart';
import '../service/empresa_service.dart';
import '../service/get_id_device.dart';

final FirebaseFirestore firestore = FirebaseFirestore.instance;

final productosResultadosProvider = StateProvider<List<Producto>>((ref) => []);

final showProductosResultadosProvider = StateProvider<bool>((ref) => true);

final signOutStateProvider = Provider<Future<void>>(
  (ref) {
    return ref.watch(userUseCaseProvider).signOut();
  },
);

final empresaProvider = StateProvider<EmpresaInfoApi?>((ref) => null);
// Proveedor para inicializar los IDs desde SharedPreferences
final initializeSelectionsProvider = FutureProvider<void>((ref) async {
  try {
    final empresa = await EmpresaSharedPreferences.loadEmpresa();
    if (empresa != null) {
      ref.read(empresaProvider.notifier).state = empresa;
    }
  } catch (e) {
    debugPrint('Error al inicializar selecciones: $e');
  }
});

// /// **Proveedor para validar el UID del punto de emisión en Firestore**
// final validatePuntoEmisionStreamProvider =
//     StreamProvider.family<EmpresaInfoApi?, String>((ref, uid) async* {
//   final String deviceId = await getDeviceId();
//   final DocumentReference docRef =
//       firestore.collection('dispositivosAsignados').doc(uid);

//   // **Escuchar cambios en Firestore en tiempo real**
//   await for (var snapshot in docRef.snapshots()) {
//     if (snapshot.exists) {
//       final data = snapshot.data() as Map<String, dynamic>;

//       if (data['dispositivo'] != deviceId) {
//         throw Exception(
//             "Este punto de emisión ya está asignado a otro dispositivo.");
//       } else {
//         yield EmpresaInfoApi.fromJson(data);
//       }
//     } else {
//       final empresaInfo = await validarPuntoEmision(uid);
//       if (empresaInfo != null) {
//         yield empresaInfo;
//       } else {
//         throw Exception("El código escaneado no es válido.");
//       }
//     }
//   }
// });





// Nuevos providers Cliente

// Providers para los estados de empresa, sucursal y punto de emisión
// final selectedEmpresaProvider = StateProvider<String?>((ref) => null);
// final selectedSucursalProvider = StateProvider<String?>((ref) => null);
// final selectedPuntoEmisionProvider = StateProvider<String?>((ref) => null);

// // Proveedor para inicializar los IDs desde SharedPreferences
// final initializeSelectionsProvider = FutureProvider<void>((ref) async {
//   try {
//     final prefs = await SharedPreferences.getInstance();

//     // Leer valores almacenados en SharedPreferences
//     final empresaId = prefs.getString('selectedEmpresaId');
//     final sucursalId = prefs.getString('selectedSucursalId');
//     final puntoEmisionId = prefs.getString('selectedPuntoEmisionId');
//     final modoApp = prefs.getString('modoApp');
//     final codigoAutorizacion = prefs.getString('codigoAutorizacion');

//     // Sincronizar con los `StateProviders`
//     ref.read(selectedEmpresaProvider.notifier).state = empresaId;
//     ref.read(selectedSucursalProvider.notifier).state = sucursalId;
//     ref.read(selectedPuntoEmisionProvider.notifier).state = puntoEmisionId;
//     ref.read(modoAppProvider.notifier).state = modoApp;
//     ref.read(codigoAutorizacionPosProvider.notifier).state = codigoAutorizacion;
//   } catch (e) {
//     debugPrint('Error al inicializar selecciones: $e');
//   }
// });

// // Proveedor para validar el UID del punto de emisión ingresado
// final validatePuntoEmisionStreamProvider =
//     StreamProvider.family<Map<String, String>?, String>((ref, uid) async* {
//   final firestore = FirebaseFirestore.instance;

//   // Obtener el ID único del dispositivo
//   final deviceId = await getDeviceId();

//   // Escuchar en tiempo real los cambios en la colección dispositivosAsignados
//   final asignadoStream =
//       firestore.collection('dispositivosAsignados').doc(uid).snapshots();

//   await for (var asignadoSnapshot in asignadoStream) {
//     if (asignadoSnapshot.exists) {
//       final data = asignadoSnapshot.data();

//       // Validar si el punto de emisión está asignado a otro dispositivo
//       if (data?['dispositivo'] != deviceId) {
//         throw Exception(
//             "Este punto de emisión ya está asignado a otro dispositivo.");
//       } else {
//         // El dispositivo coincide, obtener datos del punto de emisión
//         final datosPuntoEmision =
//             await obtenerDatosPuntoEmision(uid, firestore);
//         if (datosPuntoEmision != null) {
//           yield datosPuntoEmision;
//         } else {
//           throw Exception("UID inválido o no encontrado en sucursales.");
//         }
//       }
//     } else {
//       // Validar si el UID es válido antes de asignar el dispositivo
//       final datosPuntoEmision = await obtenerDatosPuntoEmision(uid, firestore);
//       if (datosPuntoEmision != null) {
//         // Solo asignar el dispositivo si los datos son válidos
//         await firestore.collection('dispositivosAsignados').doc(uid).set({
//           'dispositivo': deviceId,
//           'timestamp': FieldValue.serverTimestamp(),
//         });

//         // Retornar los datos del punto de emisión
//         yield datosPuntoEmision;
//       } else {
//         throw Exception(
//             "El código escaneado no es válido");
//       }
//     }
//   }
// });

// /// Función para obtener los datos del punto de emisión desde sucursales
// Future<Map<String, String>?> obtenerDatosPuntoEmision(
//     String uid, FirebaseFirestore firestore) async {
//   final snapshot = await firestore.collection('sucursales').get();

//   for (var doc in snapshot.docs) {
//     final sucursalData = doc.data();

//     if (sucursalData != null && sucursalData['puntosEmision'] != null) {
//       final puntos = (sucursalData['puntosEmision'] as List)
//           .map((e) => Map<String, dynamic>.from(e as Map))
//           .toList();

//       // Buscar el punto de emisión por UID
//       final puntoIndex = puntos.indexWhere((p) => p['uid'] == uid);

//       if (puntoIndex != -1) {
//         final puntoEmision = puntos[puntoIndex];
//         final idEmpresa = sucursalData['idEmpresa'] as String;
//         final modoApp = puntoEmision['modoApp'] as String? ?? 'default'; // Obtener modoApp directamente
//         final codigoAutorizacion = puntoEmision['codigoAutorizacion'] as String? ?? 'default'; // Obtener modoApp directamente

//         return  {
//           'idEmpresa': idEmpresa,
//           'idSucursal': doc.id,
//           'idPuntoEmision': uid,
//           'modoApp': modoApp, // Recuperado desde puntosEmision
//           'codigoAutorizacion': codigoAutorizacion,
//         };
//       }
//     }
//   }

//   // Si no se encuentra el UID
//   return null;
// }
