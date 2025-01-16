import 'dart:io';

import 'package:admin_facturacion_app/presentation/administrador/home/home_page_pos.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../domain/domain.dart';
import '../empresa_sucursal/empresa_seleccion_page.dart';
import '../empresa_sucursal/puntos_emision_seleccion_page.dart';
import '../empresa_sucursal/sucursal_seleccion_page.dart';
import 'package:device_info_plus/device_info_plus.dart';

final productosResultadosProvider = StateProvider<List<Producto>>((ref) => []);

final showProductosResultadosProvider = StateProvider<bool>((ref) => true);

final signOutStateProvider = Provider<Future<void>>(
  (ref) {
    return ref.watch(userUseCaseProvider).signOut();
  },
);

// Nuevos providers Cliente

// Providers para los estados de empresa, sucursal y punto de emisión
// final selectedEmpresaProvider = StateProvider<String?>((ref) => null);
// final selectedSucursalProvider = StateProvider<String?>((ref) => null);
// final selectedPuntoEmisionProvider = StateProvider<String?>((ref) => null);

// Proveedor para inicializar los IDs desde SharedPreferences
final initializeSelectionsProvider = FutureProvider<void>((ref) async {
  try {
    final prefs = await SharedPreferences.getInstance();

    // Leer valores almacenados en SharedPreferences
    final empresaId = prefs.getString('selectedEmpresaId');
    final sucursalId = prefs.getString('selectedSucursalId');
    final puntoEmisionId = prefs.getString('selectedPuntoEmisionId');
    final modoApp = prefs.getString('modoApp');
    final codigoAutorizacion = prefs.getString('codigoAutorizacion');

    // Sincronizar con los `StateProviders`
    ref.read(selectedEmpresaProvider.notifier).state = empresaId;
    ref.read(selectedSucursalProvider.notifier).state = sucursalId;
    ref.read(selectedPuntoEmisionProvider.notifier).state = puntoEmisionId;
    ref.read(modoAppProvider.notifier).state = modoApp;
    ref.read(codigoAutorizacionPosProvider.notifier).state = codigoAutorizacion;
  } catch (e) {
    debugPrint('Error al inicializar selecciones: $e');
  }
});

// Proveedor para validar el UID del punto de emisión ingresado
final validatePuntoEmisionStreamProvider =
    StreamProvider.family<Map<String, String>?, String>((ref, uid) async* {
  final firestore = FirebaseFirestore.instance;

  // Obtener el ID único del dispositivo
  final deviceId = await getDeviceId();

  // Escuchar en tiempo real los cambios en la colección dispositivosAsignados
  final asignadoStream =
      firestore.collection('dispositivosAsignados').doc(uid).snapshots();

  await for (var asignadoSnapshot in asignadoStream) {
    if (asignadoSnapshot.exists) {
      final data = asignadoSnapshot.data();

      // Validar si el punto de emisión está asignado a otro dispositivo
      if (data?['dispositivo'] != deviceId) {
        throw Exception(
            "Este punto de emisión ya está asignado a otro dispositivo.");
      } else {
        // El dispositivo coincide, obtener datos del punto de emisión
        final datosPuntoEmision =
            await obtenerDatosPuntoEmision(uid, firestore);
        if (datosPuntoEmision != null) {
          yield datosPuntoEmision;
        } else {
          throw Exception("UID inválido o no encontrado en sucursales.");
        }
      }
    } else {
      // Validar si el UID es válido antes de asignar el dispositivo
      final datosPuntoEmision = await obtenerDatosPuntoEmision(uid, firestore);
      if (datosPuntoEmision != null) {
        // Solo asignar el dispositivo si los datos son válidos
        await firestore.collection('dispositivosAsignados').doc(uid).set({
          'dispositivo': deviceId,
          'timestamp': FieldValue.serverTimestamp(),
        });

        // Retornar los datos del punto de emisión
        yield datosPuntoEmision;
      } else {
        throw Exception(
            "El código escaneado no es válido");
      }
    }
  }
});

/// Función para obtener los datos del punto de emisión desde sucursales
Future<Map<String, String>?> obtenerDatosPuntoEmision(
    String uid, FirebaseFirestore firestore) async {
  final snapshot = await firestore.collection('sucursales').get();

  for (var doc in snapshot.docs) {
    final sucursalData = doc.data();

    if (sucursalData != null && sucursalData['puntosEmision'] != null) {
      final puntos = (sucursalData['puntosEmision'] as List)
          .map((e) => Map<String, dynamic>.from(e as Map))
          .toList();

      // Buscar el punto de emisión por UID
      final puntoIndex = puntos.indexWhere((p) => p['uid'] == uid);

      if (puntoIndex != -1) {
        final puntoEmision = puntos[puntoIndex];
        final idEmpresa = sucursalData['idEmpresa'] as String;
        final modoApp = puntoEmision['modoApp'] as String? ?? 'default'; // Obtener modoApp directamente
        final codigoAutorizacion = puntoEmision['codigoAutorizacion'] as String? ?? 'default'; // Obtener modoApp directamente

        return  {
          'idEmpresa': idEmpresa,
          'idSucursal': doc.id,
          'idPuntoEmision': uid,
          'modoApp': modoApp, // Recuperado desde puntosEmision
          'codigoAutorizacion': codigoAutorizacion,
        };
      }
    }
  }

  // Si no se encuentra el UID
  return null;
}

/// Función para obtener los datos del punto de emisión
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
//         final idEmpresa = sucursalData['idEmpresa'] as String;

//         // Obtener el modoApp de la colección empresas
//         final empresaSnapshot =
//             await firestore.collection('empresas').doc(idEmpresa).get();

//         final empresaData = empresaSnapshot.data();
//         final modoApp = empresaData != null ? empresaData['modoApp'] as String? : null;

//         return {
//           'idEmpresa': idEmpresa,
//           'idSucursal': doc.id,
//           'idPuntoEmision': uid,
//           'modoApp': modoApp ?? 'default', // Valor por defecto si no existe
//         };
//       }
//     }
//   }

//   // Si no se encuentra el UID
//   return null;
// }

Future<String> getDeviceId() async {
  final deviceInfo = DeviceInfoPlugin();
  String deviceId;

  try {
    if (Platform.isAndroid) {
      // Obtener ID de Android
      final androidInfo = await deviceInfo.androidInfo;
      deviceId = androidInfo.id; // ID único para Android
    } else if (Platform.isIOS) {
      // Obtener ID de iOS
      final iosInfo = await deviceInfo.iosInfo;
      deviceId = iosInfo.identifierForVendor ??
          "unknown_ios_device"; // ID único para iOS
    } else {
      throw Exception("Plataforma no soportada");
    }
  } catch (e) {
    // Si falla, genera un UUID como fallback
    deviceId = "unknown_device_${DateTime.now().millisecondsSinceEpoch}";
  }

  return deviceId;
}

final saveToSharedPreferencesProvider =
    Provider<Future<void> Function(Map<String, String>)>((ref) {
  return (Map<String, String> data) async {
    final prefs = await SharedPreferences.getInstance();
    try {
      for (var entry in data.entries) {
        await prefs.setString(entry.key, entry.value);
      }
    } catch (e) {
      debugPrint('Error al guardar datos en SharedPreferences: $e');
      throw Exception('Error al guardar datos en SharedPreferences.');
    }
  };
});


// guardado firecto en sucursales
// final validatePuntoEmisionProvider = FutureProvider.family<Map<String, String>?, String>((ref, uid) async {
//   final firestore = FirebaseFirestore.instance;

//   // Obtener el ID único del dispositivo
//   final deviceId = await getDeviceId();

//   // Buscar sucursales para encontrar el punto de emisión
//   final snapshot = await firestore.collection('sucursales').get();

//   for (var doc in snapshot.docs) {
//     final data = doc.data();

//     if (data['puntosEmision'] != null) {
//       final puntos = (data['puntosEmision'] as List)
//           .map((e) => Map<String, dynamic>.from(e as Map))
//           .toList();

//       // Buscar el punto de emisión por UID
//       final puntoIndex = puntos.indexWhere((p) => p['uid'] == uid);

//       if (puntoIndex != -1) {
//         final punto = puntos[puntoIndex];

//         // Verificar si el punto ya tiene un dispositivo asignado
//         if (punto['dispositivoAsignado'] != null && punto['dispositivoAsignado'] != "") {
//           if (punto['dispositivoAsignado'] != deviceId) {
//             throw Exception("Este punto de emisión ya está asignado a otro dispositivo.");
//           } else {
//             // Ya está asignado a este dispositivo, permitir acceso
//             return {
//               'idEmpresa': data['idEmpresa'],
//               'idSucursal': doc.id,
//               'idPuntoEmision': uid,
//             };
//           }
//         }

//         // Asignar el dispositivo actual al punto de emisión
//         puntos[puntoIndex]['dispositivoAsignado'] = deviceId;

//         // Actualizar en Firebase
//         await firestore.collection('sucursales').doc(doc.id).update({
//           'puntosEmision': puntos,
//         });

//         // Retornar información necesaria
//         return {
//           'idEmpresa': data['idEmpresa'],
//           'idSucursal': doc.id,
//           'idPuntoEmision': uid,
//         };
//       }
//     }
//   }

//   // Si no se encuentra el UID, devolver null
//   return null;
// });
